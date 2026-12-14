#
# This file is the default set of rules to compile a Pebble project.
#
# Feel free to customize this to your needs.
#

import os.path
try:
    from sh import CommandNotFound, jshint, cat, ErrorReturnCode_2
    hint = jshint
except (ImportError, Exception):
    hint = None

top = '.'
out = 'build'


def options(ctx):
    ctx.load('pebble_sdk')


def configure(ctx):
    ctx.load('pebble_sdk')


def build(ctx):
    if False and hint is not None:
        try:
            hint(['--config', 'pebble-jshintrc'] + [node.abspath() for node in ctx.path.ant_glob("src/**/*.js")], _tty_out=False) # no tty because there are none in the cloudpebble sandbox.
        except ErrorReturnCode_2 as e:
            ctx.fatal("\nJavaScript linting failed (you can disable this in Project Settings):\n" + e.stdout)

    ctx.load('pebble_sdk')

    build_worker = os.path.exists('worker_src')
    binaries = []

    # FWD debug render builds only (tooling/render.sh): FWD_RENDER="TOD_DAY,COND_CLEAR" forces the scene.
    # Never set for releases; tooling/release.sh refuses to run with it set.
    fwd_render = os.environ.get('FWD_RENDER')
    fwd_face = os.environ.get('FWD_FACE', 'fire')  # FWD v0.06.00: fire | beach | combo (tooling/build_face.sh)
    if fwd_face not in ('fire', 'beach', 'combo'):
        ctx.fatal('FWD_FACE must be fire, beach or combo, got ' + fwd_face)

    for p in ctx.env.TARGET_PLATFORMS:
        ctx.set_env(ctx.all_envs[p])
        if fwd_render:
            fwd_tod, fwd_cond = fwd_render.split(',')
            ctx.env.append_value('DEFINES', ['FWD_FORCE_SCENE', 'FWD_FORCE_TOD=' + fwd_tod, 'FWD_FORCE_COND=' + fwd_cond])
        if fwd_face != 'combo':
            ctx.env.append_value('DEFINES', ['FWD_FACE_' + fwd_face.upper()])
        ctx.set_group(ctx.env.PLATFORM_NAME)
        app_elf = '{}/pebble-app.elf'.format(ctx.env.BUILD_DIR)
        ctx.pbl_program(source=ctx.path.ant_glob('src/c/**/*.c'), target=app_elf)

        if build_worker:
            worker_elf = '{}/pebble-worker.elf'.format(ctx.env.BUILD_DIR)
            binaries.append({'platform': p, 'app_elf': app_elf, 'worker_elf': worker_elf})
            ctx.pbl_worker(source=ctx.path.ant_glob('worker_src/c/**/*.c'), target=worker_elf)
        else:
            binaries.append({'platform': p, 'app_elf': app_elf})

    ctx(features='subst',
        source='package.json',
        target='js/package.json',
        is_copy=True)

    ctx.set_group('bundle')
    ctx.pbl_bundle(binaries=binaries, js=ctx.path.ant_glob(['src/pkjs/**/*.js', 'src/pkjs/**/*.json']), js_entry_file='src/pkjs/index.js')
