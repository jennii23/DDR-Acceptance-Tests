@HU-NF-02
Feature: HU-NF-02 · Detectar fatiga con alta tasa de acierto y pocas falsas alertas
  # Especificación de pruebas; no implica ejecución.

  @AT-NF02-1
  Scenario: AT-NF02-1 Esc. 1 (CF)
    Given el equipo de pruebas dispone de un mismo conjunto de casos de conducción
    And el equipo evalúa cada caso con solo señales visuales, solo señales del volante y ambas señales
      | configuración            |
      | solo señales visuales    |
      | solo señales del volante |
      | ambas señales            |
    When el equipo ejecuta la evaluación de las tres configuraciones
    Then la configuración con ambas señales alcanza las metas de la Hipótesis 2
      | métrica                                   | meta mínima            |
      | detección con ambas señales               | 85 %                   |
      | mejora frente a cada señal por separado   | 10 puntos porcentuales |
    And la configuración con ambas señales supera en al menos 10 puntos porcentuales a cada señal por separado

  @AT-NF02-2
  Scenario: AT-NF02-2 Esc. 2 (CF)
    Given el equipo ejecutó la evaluación de las tres configuraciones
    When el equipo registra los resultados de cada configuración
      | configuración            | datos a documentar                |
      | solo señales visuales    | falsos negativos y falsos positivos |
      | solo señales del volante | falsos negativos y falsos positivos |
      | ambas señales            | falsos negativos y falsos positivos |
    Then el equipo documenta los falsos negativos y los falsos positivos de cada configuración
    And el equipo compara los resultados entre configuraciones

  @AT-NF02-3
  Scenario Outline: AT-NF02-3 Esc. 3 (EX)
    Given la configuración con ambas señales obtuvo <detección> % de detección y <mejora> puntos de mejora
    And esos valores no cumplen las metas de detección
    When el equipo analiza los resultados
    Then el equipo documenta el hallazgo
    And el equipo decide <decisión> la hipótesis en la siguiente iteración

    # Valores de ejemplo para el diseño de la prueba; no son mediciones.
    Examples:
      | detección | mejora | decisión  |
      | 80        | 12     | modificar |
      | 88        | 6      | modificar |
      | 70        | 2      | descartar |
      | 84        | 9      | mantener  |
