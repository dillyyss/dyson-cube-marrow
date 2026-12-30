// npm install --prefix build/shader-tools --ignore-scripts @webgpu/glslang@0.0.15
const fs = require('node:fs');
require('./build/shader-tools/node_modules/@webgpu/glslang')().then(compiler => {
  for (const effect of ['hologram','receiver_hex','rail_beam','rail_electric']) for (const [ext, stage] of [['vert','vertex'], ['frag','fragment']]) {
    const name = effect + '.' + ext;
    const words = compiler.compileGLSL(fs.readFileSync('shaders/' + name, 'utf8'), stage);
    const bytes = Buffer.from(words.buffer, words.byteOffset, words.byteLength);
    if (bytes.length > 16384) throw new Error(name + ' exceeds shader buffer');
    fs.writeFileSync('dyson_cube_marrow/assets/dysoncubeproject/data/' + name + '.bin', bytes);
    console.log(name, bytes.length);
  }
});
