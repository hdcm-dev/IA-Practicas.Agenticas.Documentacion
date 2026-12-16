# Tool-Prompt — Demostración modo de orquestacion

> **Invocación**: Leer y ejecutar `/IA/Practicas/IA-Practicas.Agenticas.Documentacion/PROMPTs/DEVs/Features/01-Creando-Orquestacion-Agentica/Crear-Escenerios-Orquestacion-Agentica.md`
>
> **Overview**:  Demostración modo de orquestacion

---

## Contexto


  Necesito que en `/IA/Practicas/IA-Practicas.Agenticas` crees agentes que orquestan a otros gentes haciendo una tarea organizado de dos modos diferentes

  El propocito demostrar cual es el mejor modo de orquestar agentes y cual consume mas tokens.

  Van a haber 2 agentes orquestadores y 4 agentes especilizados

  - AG-A es un agente orquestador,
  - AG-B es otro agente orquestador
  - AG-C es un agente redactor de cuentos niños.
  - AG-D es un agente revisor gramatical y ortografico, arregla y corrije
  - AG-E es un agente diseñador de la pagina web que muestra el cuento creado por los agentes AG-C y AG-D
  - AG-F es un agente diseñador grafico, mejora los aspectos visuales, crear las graficas y las introduce en el diseño de la página web


## Objetivos
  Demostrar cual es la mejor metodología, la que menor tokens consume. y mas eficiente a la hora de trabajar

## Solicitudes

  Introducir dos molidades de orquestación

  - Modo 1: Primer ejemplo:
    - Haz dos agentes orquestadores principales: AG-A y AG-B
    - El agente principal AG-A debe orquestar a los agentes AG-C y AG-D.
    - El agente principal AG-B debe orquestar a los agentes AG-E y AG-F
    La carpeta de trabajo para este ejemplo: `/IA/Practicas/IA-Practicas.Agenticas/Ejemplo-1/`
    La salida  parciales e intermedias en `/IA/Practicas/IA-Practicas.Agenticas/Ejemplo-1/OUPUTs`
    La salida final de estos agentes es en `/IA/Practicas/IA-Practicas.Agenticas/Ejemplo-1/ARTIFACTs`
    El prompt ejemplo que lo invoque está en `/IA/Practicas/IA-Practicas.Agenticas/Ejemplo-1/PROMPTs`

   - Modo2: Segundo ejemplo
    En este modo todos los agentes son lanzados desde el hilo principal, cada uno con su rol bien definido.

    La carpeta de trabajo para este ejemplo: `/IA/Practicas/IA-Practicas.Agenticas/Ejemplo-2/`
    La salida parciales e intermedias en `/IA/Practicas/IA-Practicas.Agenticas/Ejemplo-2/OUPUTs`
    La salida final de estos agentes es en `/IA/Practicas/IA-Practicas.Agenticas/Ejemplo-2/ARTIFACTs`
    El prompt ejemplo que lo invoque está en `/IA/Practicas/IA-Practicas.Agenticas/Ejemplo-2/PROMPTs`
   
   Crea los agentes, skill necesarios para cada `Ejemplo-1` y `Ejemplo-2`, segui las convenciones de claude-code para vscode en como organizar los agent, skill, memory,

   Para el prompt ejemplo debe pedir que cree una pagina web ilustrada en el que redacte una version breve (3 parrafos) del gato con botas.

   Cuando termines ambos prompt redacta ejecutalos y hace un analisis sobre el consumo de tokens, fundamenta cada caso siempre dentro del entorno vscode con la extension claude-code, el documento redactalo en `/IA/Practicas/IA-Practicas.Agenticas/Guides/Orquestacion-Agentica/Orquestacion-Agentica-Guide.md`, Agrega definiciones de agentes, subagentes, contexto principal, hilo principal, agente principal, limitaciones de creacion de agentes y subagentes, tipos de agentes, plantillas de redacción de agentes, skill, y otros artefactos de claudecode. El documento que sea autocontenido, no delta, organizado con sesiones jerarquicas, indice, ejemplos, definiciones, preguntas generadoras de concepto acompañado de preguntas que den fundmanto a al concepto.

---

## Reglas

  - No inventar información. 
  - Toda afirmación debe estar respaldada por evidencia verificable.
