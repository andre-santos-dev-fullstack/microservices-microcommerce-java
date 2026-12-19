/**
 * Contratos de eventos de integração trocados entre serviços pelo RabbitMQ.
 *
 * <p>Só records, sem regra de negócio e sem dependências (nem do Spring AMQP). Só quem publica ou
 * consome um evento referencia este módulo: o Catalog não o conhece.
 */
package com.microcommerce.contracts;
