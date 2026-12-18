$file = "C:\Users\Jorge_Luis\Documents\Portafolio de Jorge Luis Quintero\assets\css\styles.css"
$lines = Get-Content $file

# Buscar el índice del comentario (línea 443 según resultados anteriores)
for ($i = 0; $i -lt $lines.Count; $i++) {
    if ('SECCI N CONTACTO' -in $lines[$i]) {
        # Insertar estilos después de la línea anterior al comentario
        $beforeEnd = $lines[0..($i - 1)]
        $afterStart = $lines[$i..($lines.Count - 1)]
        
        $stylesText = @"
/* ============================================
    SECCI N HABILIDADES (GRID RESPONSIVE)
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

"@

$lines = $beforeEnd + @($stylesText, '/* ============================================', '    SECCI N CONTACTO' , '    */') + $afterStart

Set-Content -Path $file -Value ($lines -join "`n") -Encoding UTF8
Write-Host "Estilos insertados"
exit
}

Write-Host "No se encontró la línea"