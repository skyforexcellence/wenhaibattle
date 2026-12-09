import assert from 'node:assert/strict'
import { readFileSync, readdirSync } from 'node:fs'
import { dirname, join } from 'node:path'
import { fileURLToPath } from 'node:url'
import test from 'node:test'

const root = dirname(dirname(fileURLToPath(import.meta.url)))
const font = 'res://assets/template/fonts/ui_regular.tres'

test('reference game text is English and uses Exo 2 with bundled Noto Sans SC fallback', () => {
  const composite = readFileSync(join(root, 'assets/template/fonts/ui_regular.tres'), 'utf8')
  assert.ok(composite.includes('res://assets/template/fonts/Exo2-VF.subset.woff2'))
  assert.ok(composite.includes('res://assets/template/fonts/noto_sans_sc_regular.tres'))
  const cjk = readFileSync(join(root, 'assets/template/fonts/noto_sans_sc_regular.tres'), 'utf8')
  assert.ok(cjk.includes('res://assets/template/fonts/NotoSansSC-VF.subset.woff2'))
  const scripts = readdirSync(join(root, 'scripts')).filter((name) => name.endsWith('.gd'))
  for (const path of ['project.godot', ...scripts.map((name) => `scripts/${name}`)]) {
    const source = readFileSync(join(root, path), 'utf8')
    assert.doesNotMatch(source.replaceAll('简体中文', ''), /\p{Script=Han}/u, path)
    assert.doesNotMatch(source, /stargrave_ui\.ttf/, path)
  }
  for (const path of ['autoload/manus_font_theme.gd', 'scripts/title_screen.gd', 'scripts/game.gd']) {
    assert.ok(readFileSync(join(root, path), 'utf8').includes(font), path)
  }
})
