'use strict';
// event() só escreve a lista de atividade quando o stdout é um terminal.
Object.defineProperty(process.stdout, 'isTTY', { value: true });
