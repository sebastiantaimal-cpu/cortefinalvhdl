## Problemas encontrados durante el curso

1. **Recursos para la implementación de distintos proyectos:** Escasez de recursos para la implementación de distintos proyectos, lo cual limitó el desarrollo de propuestas quizá más ambiciosas o diferentes a los que podríamos llamar comunes.
2. **Acceso limitado a las tarjetas FPGA:** El acceso limitado a las tarjetas FPGA restringía un avance real en el desarrollo y aprendizaje de VHDL, limitando los proyectos a simulaciones simples, donde los errores se hacían mucho más problemáticos debido a la incapacidad de resolverlos al momento.
3. **Tiempos de entrega:** Los plazos de entrega resultaron ajustados frente al tiempo que exige el diseño e implementación de los proyectos, no tanto por la materia en sí, sino frente a la carga académica general que no permitía un enfoque real ni adecuado.
4. **Limitación en el estudio independiente:** El uso de modelos de hardware y versiones de software anteriores dificultó el estudio autónomo, al haber menos guías directas y mayores detalles de compatibilidad o configuración al resolver dudas por cuenta propia.
5. **Limitaciones frente a tecnologías actuales:** Trabajar con plataformas y herramientas desactualizadas frente a las tecnologías actuales implica una brecha respecto a los entornos y flujos modernos de diseño digital, requiriendo adaptación adicional en el futuro.
## Archivos del repositorio

- `alu.vhd`: Unidad aritmético-lógica (ALU) de 8 bits y generación de banderas `NZVC`.
- `alu_top.vhd`: Nivel superior (*top-level*) de la ALU para integración y pruebas en la FPGA.
- `alu_top_tb.vhd`: Banco de pruebas (*testbench*) para simulación funcional de la ALU.
- `deco_hex_8bit.vhd`: Decodificador hexadecimal de 8 bits hacia displays de 7 segmentos.
- `memory.vhd`: Control y direccionamiento del bloque de memoria y puertos de E/S.
- `memory_top.vhd`: Nivel superior (*top-level*) del sistema de memoria y visualización.
- `rom_128x8_sync.vhd`: Memoria ROM síncrona de 128 direcciones por 8 bits.
- `rw_96x8_sync.vhd`: Memoria RAM síncrona de lectura/escritura de 96 direcciones por 8 bits.
