declare const registry: { get: (name: string) => unknown };
export const route = () => registry.get("ListAccountsQueryHandler");
