import "package:code_builder/code_builder.dart";

import "data_emitter_context.dart";
import "../ir/model.dart";
import "../ir/names.dart";
import "../utils/naming.dart";
import "selection_comparison.dart";

List<Reference> fragmentInterfaceRefs({
  required DataEmitterContext ctx,
  required Set<FragmentName> fragmentSpreads,
  required TypeName parentTypeName,
  required Map<ResponseKey, FieldIR> fields,
  required List<Reference> baseImplements,
}) {
  final refs = <Reference>[...baseImplements];
  final seen = <String>{
    for (final ref in baseImplements)
      if (ref.symbol != null) "${ref.symbol}|${ref.url ?? ''}",
  };

  final expanded = expandFragmentSpreads(
    ctx: ctx,
    fragmentSpreads: fragmentSpreads,
  );

  for (final fragmentName in expanded) {
    final fragmentUrl = ctx.fragmentSourceUrls[fragmentName];
    if (fragmentUrl == null) continue;
    final interfaceKey = [
      if (ctx.fragmentInfo[fragmentName]?.inlineTypes
              .contains(parentTypeName) ??
          false)
        inlineInterfaceKey(fragmentName, parentTypeName),
      fragmentName.value,
    ]
        .where(
          (key) => canImplementInterface(
            ctx: ctx,
            fields: fields,
            interfaceKey: key,
          ),
        )
        .firstOrNull;
    if (interfaceKey == null) continue;
    final interfaceName = builtClassName(interfaceKey);
    final url = "$fragmentUrl#data";
    if (!seen.add("$interfaceName|$url")) continue;
    refs.add(Reference(interfaceName, url));
  }

  return refs;
}

List<FragmentName> expandFragmentSpreads({
  required DataEmitterContext ctx,
  required Set<FragmentName> fragmentSpreads,
}) {
  final ordered = <FragmentName>[];
  final seen = <FragmentName>{};

  void visit(FragmentName name) {
    if (!seen.add(name)) return;
    ordered.add(name);
    final info = ctx.fragmentInfo[name];
    if (info == null) return;
    for (final nested in info.selectionSet.unconditionalFragmentSpreads) {
      visit(nested);
    }
  }

  for (final name in fragmentSpreads) {
    visit(name);
  }

  return ordered;
}

String inlineInterfaceKey(FragmentName fragment, TypeName typeCondition) =>
    "${fragment.value}__as${typeCondition.value}";

String nestedInterfaceKey(String interfaceKey, ResponseKey field) =>
    "${interfaceKey}_${field.value}";

/// The fragment interfaces that [parentInterfaces] declare as the type of
/// [field], unless they declare it with the interface of a reused fragment.
List<String> nestedInterfaceKeys({
  required DataEmitterContext ctx,
  required Iterable<String> parentInterfaces,
  required ResponseKey field,
}) =>
    {
      for (final parent in parentInterfaces)
        for (final key in ctx.interfaceWithParents(parent))
          if (ctx.fragmentInterfaceSelections[key]?.fields[field]?.selectionSet
              case final nested? when nested.reuseFragment == null)
            nestedInterfaceKey(key, field),
    }.toList();

Reference interfaceReference(DataEmitterContext ctx, String interfaceKey) {
  final url =
      ctx.fragmentSourceUrls[ctx.interfaceKeyToFragmentName[interfaceKey]];
  return Reference(
    builtClassName(interfaceKey),
    url == null ? "#data" : "$url#data",
  );
}

/// The key of the fragment interface [reference] points to, or null if it is a
/// data class.
String? interfaceKeyOf(DataEmitterContext ctx, Reference reference) {
  final symbol = reference.symbol;
  if (symbol == null || !symbol.startsWith("G")) return null;
  final key = symbol.substring(1);
  return ctx.fragmentInterfaceSelections.containsKey(key) ? key : null;
}
