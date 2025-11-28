using OffsetArrays  # 各配列0スタート用
# import Pkg; Pkg.add("OffsetArrays")

# ---------- Step 2: 拡張真理値ベクトルを作成 ----------
function build_extended_truth_vector(m::OffsetArray{Int}, n::Int)
    N = 3^n
    t = OffsetArray(zeros(Int, N), 0:(N-1))

    # 3変数 拡張真理値ベクトル 手書き
    t[0] = m[0]
    t[1] = m[1]
    t[2] = m[0] ⊻ m[1]
    t[3] = m[2]
    t[4] = m[3]
    t[5] = m[2] ⊻ m[3]
    t[6] = m[0] ⊻ m[2]
    t[7] = m[1] ⊻ m[3]
    t[8] = m[0] ⊻ m[1] ⊻ m[2] ⊻ m[3]
    t[9] = m[4]
    t[10] = m[5]
    t[11] = m[4] ⊻ m[5]
    t[12] = m[6]
    t[13] = m[7]
    t[14] = m[6] ⊻ m[7]
    t[15] = m[4] ⊻ m[6]
    t[16] = m[5] ⊻ m[7]
    t[17] = m[4] ⊻ m[6] ⊻ m[5] ⊻ m[7]
    t[18] = m[0] ⊻ m[4]
    t[19] = m[1] ⊻ m[5]
    t[20] = m[0] ⊻ m[1] ⊻ m[4] ⊻ m[5]
    t[21] = m[2] ⊻ m[6]
    t[22] = m[3] ⊻ m[7]
    t[23] = m[2] ⊻ m[3] ⊻ m[6] ⊻ m[7]
    t[24] = m[0] ⊻ m[2] ⊻ m[4] ⊻ m[6]
    t[25] = m[1] ⊻ m[3] ⊻ m[5] ⊻ m[7]
    t[26] = m[0] ⊻ m[1] ⊻ m[2] ⊻ m[3] ⊻ m[4] ⊻ m[5] ⊻ m[6] ⊻ m[7]
    
    return t
end


# ---------- Step 3: 重みベクトルを作成 ----------
function build_weight_vector(t::OffsetArray{Int}, n::Int)
    w = OffsetArray(zeros(Int, 2^n), 0:2^n-1)  # 重みベクトル

    w[0] = t[0]  + t[2]  + t[6]  + t[8]  + t[18] + t[20] + t[24] + t[26]
    w[1] = t[1]  + t[2]  + t[7]  + t[8]  + t[19] + t[20] + t[25] + t[26]
    w[2] = t[3]  + t[5]  + t[6]  + t[8]  + t[21] + t[23] + t[24] + t[26]
    w[3] = t[4]  + t[5]  + t[7]  + t[8]  + t[21] + t[23] + t[25] + t[26]
    w[4] = t[9]  + t[11] + t[15] + t[17] + t[18] + t[20] + t[24] + t[26]
    w[5] = t[10] + t[11] + t[16] + t[17] + t[19] + t[20] + t[25] + t[26]
    w[6] = t[12] + t[14] + t[15] + t[17] + t[21] + t[23] + t[24] + t[26]
    w[7] = t[13] + t[14] + t[16] + t[17] + t[21] + t[23] + t[25] + t[26]

    return w
end

# 例: 3 変数関数 (真理値表は任意)
n = 3 # 変数の個数
m = OffsetArray([0,1,1,0,0,1,0,1], 0:2^n-1)  # 真理値ベクトル

# ---------- Step 2: 拡張真理値ベクトルを作成 ----------
t = build_extended_truth_vector(m, n)

# ---------- Step 3: 重みベクトルを作成 ----------
w = build_weight_vector(t, n)

println("m : ", m)
println("t : ", t)
println("w : ", w)
