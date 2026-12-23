# Why not 全部 user scope に置く: stripe plugin は skill を常時 ~1.5k tok 積むので，
# フラグを付けた起動でそのプロジェクト (local scope) にだけ入れる．
#
# Why not 起動のたびに入れ直す: local scope の定義はプロジェクト側
# (~/.claude.json / .claude/settings.local.json) に残るので，二度目以降は素の
# `claude` でも有効になる．外すのは `claude mcp remove <name> --scope local` /
# `claude plugin disable <name> --scope local`．
#
# Why not Lua に移す: optional_local の文字列分割は Lua の表で書いたほうが
# 読みやすいが，fish から呼ぶ入口は残るので
# `command claude` への引数渡しが二層をまたぐ．optional_local が
# 増えて文字列表現が破綻し始めたら移行を考え直す．
function claude
    # --<flag> を付けた起動でだけ local scope に入れるもの．
    # 増やすときは `<flag>:<kind>:<name>:<payload>` の行を足す．
    # kind=mcp は payload を `mcp add-json` に渡す JSON，kind=plugin は payload なし．
    # JSON 側の ':' は `string split -m 3` が 4 要素目に残すので割れない．
    set -l optional_local \
        'stripe:plugin:stripe@claude-plugins-official:'

    for entry in $optional_local
        set -l spec (string split -m 3 ':' -- $entry)
        set -l flag "--$spec[1]"
        contains -- $flag $argv; or continue

        set -l i (contains -i -- $flag $argv)
        set -e argv[$i[1]]

        # Why not 事前に入っているか調べる: `mcp get` は user scope の同名も拾うので，
        # 同名を local で上書きする場面で「既にある」と誤判定して投入を飛ばす．
        # どちらの投入コマンドも二重投入なら stderr に出して exit 1 するだけなので，
        # それを捨てて投入側に判定を任せる．初回だけ stdout に結果が出る．
        switch $spec[2]
            case mcp
                command claude mcp add-json $spec[3] $spec[4] --scope local 2>/dev/null
            case plugin
                command claude plugin enable $spec[3] --scope local 2>/dev/null
        end
    end

    command claude $argv
end
