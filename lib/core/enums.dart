enum UserRole {
  client,
  washer,
}

enum ServiceStatus {
  requested,  // Solicitado por cliente
  accepted,   // Aceptado por lavador
  en_camino,  // Lavador en camino (solo domicilio)
  en_servicio,// Lavando
  finalized,  // Terminado
  cancelled,  // Cancelado
}

enum ServiceType {
  local,      // El cliente va al lavadero
  domicilio,  // El lavador va al cliente
}

enum WashType {
  simple,
  completo,
  premium,
}
