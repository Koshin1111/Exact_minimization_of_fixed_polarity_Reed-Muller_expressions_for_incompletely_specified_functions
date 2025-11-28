using OffsetArrays  # 各配列0スタート用
# import Pkg; Pkg.add("OffsetArrays")

# ---------- Step 1: 閾値を取得 ----------
function get_threshold()
    #println("Threshold value = ")
    threshold = 5
    return threshold
end



# ---------- Step 2: 拡張真理値ベクトルを作成 ----------
# m       :: OffsetArray  → 通常の真理値表 (2^n 要素)
# n       :: Int          → 変数の個数
function build_extended_truth_vector(m::OffsetArray{Int}, n::Int)
    N = 3^n
    t = OffsetArray(zeros(Int, N), 0:(N-1))


    #--- t の構築 ---

    for i in 0:(N-1)    # t の全要素
        digit = OffsetArray(zeros(Int, n), 0:(n-1))

        for j in 0:(n-1)    # 3進数の各桁（変数に対応） 3^2:x_1 3^1:x_2 3^0:x_3
            digit[j] = div(i, 3^j) % 3 # 3^j桁目の整数を抽出
        end     

        # 再帰関数
        function Construct_t(j::Int, digit::OffsetArray{Int})

            if j == n-1 && digit[j] !== 2 # 最後の桁まで展開
                # digit → m の要素のインデックスに変換
                index = 0

                for k in 0:n-1
                    index += digit[k] * 2^(n-1-k)
                end

                t[i] ⊻= m[index]    # t[i] 更新

            elseif digit[j] == 2
                digit[j] = 0
                Construct_t(j, digit)

                digit[j] = 1
                Construct_t(j, digit)

                digit[j] = 2    # d[j] を元に戻す
            else
                Construct_t(j + 1, digit)
            end
            return
        end

        Construct_t(0, digit)
    end
    
    return t
end






# ---------- Step 3: 重みベクトルを作成 ----------
# t       :: OffsetArray  → 通常の真理値表 (2^n 要素)
# n       :: Int          → 変数の個数
function build_weight_vector(t::OffsetArray{Int}, n::Int)
    T = OffsetArray(zeros(Int, 2^n), 0:2^n-1)  # 加算対象の拡張真理値ベクトル
    w = OffsetArray(zeros(Int, 2^n), 0:2^n-1)  # 重みベクトル


    polarity_vector = OffsetArray(zeros(Int, n), 0:(n-1))
    digit = OffsetArray(zeros(Int, n), 0:(n-1))
    
    for i in 0:2^n-1    # 極性ベクトル分ループ

        # i を2進数の極性ベクトルに変換
        for j in 0:(n-1)   
            polarity_vector[j] = div(i, 2^j) % 2 # 2^j桁目の整数を抽出
        end 

        # 加算対象ベクトル T_i の生成
        for j in 0:2^n-1
            # j から対応する3進数を生成
            for k in 0:(n-1)   
                if div(j, 2^k)%2 == 0 # 2^j桁目の整数を抽出
                    digit[k] = polarity_vector[k]

                elseif div(j, 2^k)%2 == 1
                    digit[k] = 2
                end
            end   

            # digit → t の要素のインデックスに変換
            index = 0

            for k in 0:n-1
                index += digit[k] * 3^(n-1-k)
            end

            T[j] = t[index] # T[j] 格納
        end


        # 重みベクトル w_i の構築
        for j in 0:2^n-1
            w[i] += T[j]
        end
    end

    return w
end




# 例: 3 変数関数 (真理値表は任意)
n = 3 # 変数の個数
m = OffsetArray([0,1,1,0,0,1,0,1], 0:2^n-1)  # 真理値ベクトル

# ---------- Step 1: 閾値を取得 ----------
#threshold = get_threshold()  # ここでは手入力を省略

# ---------- Step 2: 拡張真理値ベクトルを作成 ----------
t = build_extended_truth_vector(m, n)

# ---------- Step 3: 重みベクトルを作成 ----------
w = build_weight_vector(t, n)

# ---------- Step 4: 最小のFPRMを得る ----------
#FPRM = get_FPRM()

println("真理値ベクトル m = ", m)
println("拡張真理値ベクトル t = ", t)
println("重みベクトル w = ", w)
