"""Stage-4 acceptance check: renders a few scripts with map_editor_cli --readable
and verifies the structure/text promised by MAP_EDITOR_PROMPT_STAGE4.md.

usage: python check_readable.py <map_editor_cli.exe> <rom>
"""
import subprocess
import sys

CASES = {
    166: {
        'name': 'farm south exit',
        'expect': [
            'if (getActorFacing(0) != 0) return;',
            'if (骑马状态() == 1) {',
            'if (手上没拿东西() == 0 && 抱起鸡状态() == 3) {',
            'talkDisplayInstant(1);  // 「不能抱着鸡外出、」',
            'fadeOut(2, 1);',
            'SET_MAP(3, 168, 24);',
            'setActorPosition(0, 168, 24, 0);',
            'fadeIn(2, 1);',
        ],
    },
    172: {
        'name': 'farm north exit / Kai intro',
        'expect': [
            'if (getActorFacing(0) != 1) return;',
            'mem[0] = 事件变量1;',
            'mem[1] = 事件变量2;',
            'mem[2] = 事件变量3;',
            'mem[3] = 事件变量0;',
            'SET_MAP(7, 104, 496);',
            'setActorPosition(0, 104, 496, 1);',
            '事件变量301 == 0',
            'mem[3] == 1',
            'mem[1] == 30',
            'mem[2] >= 9',
            'mem[2] < 19',
            'getActorLocation(18) != 7',
            '写入事件变量 301 = 1;',
            'PLAY_SCRIPT(796);',
            'fadeIn(2, 1);',
        ],
    },
    796: {
        'name': 'Kai debut dialogue',
        'expect': [
            'talkDisplay(0);  // 「凯伊哥哥！！」',
            'talkDisplay(1);  // 「我们很久没见了、',
            'talkDisplay(2);  // 「啊、海之家后天就开了。',
            '[speaker 5, portrait 177] 凯伊哥哥！！',
            '[speaker 3, portrait 8] 我们很久没见了',
            '[speaker 26, portrait 153] 啊、海之家后天就开了。',
        ],
    },
}


def main():
    cli, rom = sys.argv[1], sys.argv[2]
    failures = 0
    for index, case in CASES.items():
        out = subprocess.run([cli, '--readable', rom, str(index)], capture_output=True,
                             text=True, encoding='utf-8', errors='replace').stdout
        missing = [item for item in case['expect'] if item not in out]
        if missing:
            failures += 1
            print('FAIL #%d (%s)' % (index, case['name']))
            for item in missing:
                print('   missing: %s' % item)
        else:
            print('ok   #%d (%s) - %d checks' % (index, case['name'], len(case['expect'])))
    print()
    print('%d scripts, %d failures' % (len(CASES), failures))
    print()
    print('note: _the pseudo code follows the bytecode semantics. Where this document')
    print('      shows the opposite polarity (e.g. "if (cond063() != 1)" while the')
    print('      code is "beq" after materialising "(骑马状态() == 1)"), the bytecode')
    print('      wins: beq jumps when the materialised value is 0, so the block body')
    print('      runs when the condition holds.')
    return 1 if failures else 0


if __name__ == '__main__':
    sys.exit(main())
