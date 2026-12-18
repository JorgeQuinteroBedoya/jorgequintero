$file = "C:\Users\Jorge_Luis\Documents\Portafolio de Jorge Luis Quintero\assets\css\styles.css"

# Leer todo el archivo en una sola variable para evitar problemas con saltos de línea
$content = Get-Content $file -Raw

# Insertar estilos después del patrón "SECCIÓN CONTACTO"
$pattern = '/* ============================================\n    SECCIÓN CONTACTO'
$newPattern = '/* ============================================\n    SECCIÓN HABILIDADES (GRID RESPONSIVE)\n    ============================================ */\n\n.skills-grid {\n  display: grid;\n  gap: var(--spacing-sm);\n}\n\n@media (min-width: 768px) {\n  .skills-grid {\n    grid-template-columns: repeat(3, 1fr);\n  }\n}\n\n.skill-item {\n  display: flex;\n  align-items: center;\n  padding: var(--spacing-sm) 0;\n  border-top: 1px solid var(--color-border);\n  gap: var(--spacing-sm);\n}\n\n.skill-item:first-child {\n  border-top: none;\n}\n\n.skill-name-label {\n  font-family: var(--font-family-sans);\n  text-transform: uppercase;\n  letter-spacing: 0.12em;\n  font-size: 0.8rem;\n  color: var(--color-text-primary);\n  min-width: 150px;\n}\n\n/* ============================================\n    SECCIÓN CONTACTO'

$styles = @'
/* ============================================
    SECCIÓN HABILIDADES (GRID RESPONSIVE)
    ============================================ */

.skills-grid {
  display: grid;
  gap: var(--spacing-sm);
}

@media (min-width: 768px) {
  .skills-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}

.skill-item {
  display: flex;
  align-items: center;
  padding: var(--spacing-sm) 0;
  border-top: 1px solid var(--color-border);
  gap: var(--spacing-sm);
}

.skill-item:first-child {
  border-top: none;
}

.skill-name-label {
  font-family: var(--font-family-sans);
  text-transform: uppercase;
  letter-spacing: 0.12em;
  font-size: 0.8rem;
  color: var(--color-text-primary);
  min-width: 150px;
}

'@

if ($content -match $pattern) {
    $content = $content.Replace($pattern, $styles + '/* ============================================', $replaceAtLastOccurrenceOnly, $ReplaceOptions::None)
    Set-Content $file $content -Encoding UTF8
    Write-Host "Estilos de habilidades insertados correctamente" -ForegroundColor Green
} else {
    Write-Host "Patrón no encontrado" -ForegroundColor Red
}
