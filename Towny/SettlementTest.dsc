TestSettlement:
    type: world
    events:
        on settlements settlement join:
        - announce to_ops "<context.resident> <context.state> <context.settlement>"
        on settlements settlement leave:
        - announce to_ops "<context.resident> <context.state> <context.settlement>"