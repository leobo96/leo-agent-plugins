export class CreateAccountCommandHandler {
  async execute(command: { id: string }): Promise<{ id: string; balance: number }> {
    return { id: command.id, balance: 0 };
  }
}
