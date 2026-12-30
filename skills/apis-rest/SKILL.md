---
name: apis-rest
description: Consumir o crear APIs
---
1. Lee la documentacion o una respuesta real antes de asumir campos.
2. Pon tiempo limite en las peticiones y trata los codigos 4xx y 5xx.
3. Las claves van en variables de entorno o un archivo privado.
4. Ante un 429 espera y reintenta pocas veces.
5. Al crear una API, valida la entrada y escucha en 127.0.0.1.
