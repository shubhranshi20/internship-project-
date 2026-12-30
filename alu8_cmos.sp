* Transistor-level static CMOS ALU
.subckt alu8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 op0 op1 op2 y0 y1 y2 y3 y4 y5 y6 y7 carry zero vdd vss
Xp1 n1 op0 vdd vss inv
Xp2 n2 op1 vdd vss inv
Xp3 n3 op2 vdd vss inv
Xp4 n4 n1 n2 vdd vss nand
Xp5 n5 n4 vdd vss inv
Xp6 n6 n5 n3 vdd vss nand
Xp7 n7 n6 vdd vss inv
Xp8 n8 op0 n2 vdd vss nand
Xp9 n9 n8 vdd vss inv
Xp10 n10 n9 n3 vdd vss nand
Xp11 n11 n10 vdd vss inv
Xp12 n12 n1 op1 vdd vss nand
Xp13 n13 n12 vdd vss inv
Xp14 n14 n13 n3 vdd vss nand
Xp15 n15 n14 vdd vss inv
Xp16 n16 op0 op1 vdd vss nand
Xp17 n17 n16 vdd vss inv
Xp18 n18 n17 n3 vdd vss nand
Xp19 n19 n18 vdd vss inv
Xp20 n20 n1 n2 vdd vss nand
Xp21 n21 n20 vdd vss inv
Xp22 n22 n21 op2 vdd vss nand
Xp23 n23 n22 vdd vss inv
Xp24 n24 op0 n2 vdd vss nand
Xp25 n25 n24 vdd vss inv
Xp26 n26 n25 op2 vdd vss nand
Xp27 n27 n26 vdd vss inv
Xp28 n28 n1 op1 vdd vss nand
Xp29 n29 n28 vdd vss inv
Xp30 n30 n29 op2 vdd vss nand
Xp31 n31 n30 vdd vss inv
Xp32 n32 op0 op1 vdd vss nand
Xp33 n33 n32 vdd vss inv
Xp34 n34 n33 op2 vdd vss nand
Xp35 n35 n34 vdd vss inv
Xp36 n36 n7 n11 vdd vss nor
Xp37 n37 n36 vdd vss inv
Xp38 n38 a0 n37 vdd vss nand
Xp39 n39 n38 vdd vss inv
Xp40 n40 b0 n37 vdd vss nand
Xp41 n41 n40 vdd vss inv
Xp42 n42 n41 n11 vdd vss nand
Xp43 n43 n41 n42 vdd vss nand
Xp44 n44 n11 n42 vdd vss nand
Xp45 n45 n43 n44 vdd vss nand
Xp46 n46 n39 n45 vdd vss nand
Xp47 n47 n39 n46 vdd vss nand
Xp48 n48 n45 n46 vdd vss nand
Xp49 n49 n47 n48 vdd vss nand
Xp50 n50 n49 n11 vdd vss nand
Xp51 n51 n49 n50 vdd vss nand
Xp52 n52 n11 n50 vdd vss nand
Xp53 n53 n51 n52 vdd vss nand
Xp54 n54 n39 n45 vdd vss nand
Xp55 n55 n54 vdd vss inv
Xp56 n56 n49 n11 vdd vss nand
Xp57 n57 n56 vdd vss inv
Xp58 n58 n55 n57 vdd vss nor
Xp59 n59 n58 vdd vss inv
Xp60 n60 n53 n37 vdd vss nand
Xp61 n61 n60 vdd vss inv
Xp62 n62 a0 b0 vdd vss nand
Xp63 n63 n62 vdd vss inv
Xp64 n64 n63 n15 vdd vss nand
Xp65 n65 n64 vdd vss inv
Xp66 n66 a0 b0 vdd vss nor
Xp67 n67 n66 vdd vss inv
Xp68 n68 n67 n19 vdd vss nand
Xp69 n69 n68 vdd vss inv
Xp70 n70 a0 b0 vdd vss nand
Xp71 n71 a0 n70 vdd vss nand
Xp72 n72 b0 n70 vdd vss nand
Xp73 n73 n71 n72 vdd vss nand
Xp74 n74 n73 n23 vdd vss nand
Xp75 n75 n74 vdd vss inv
Xp76 n76 a0 vdd vss inv
Xp77 n77 n76 n27 vdd vss nand
Xp78 n78 n77 vdd vss inv
Xp79 n79 a1 n35 vdd vss nand
Xp80 n80 n79 vdd vss inv
Xp81 n81 n61 n65 vdd vss nor
Xp82 n82 n81 vdd vss inv
Xp83 n83 n82 n69 vdd vss nor
Xp84 n84 n83 vdd vss inv
Xp85 n85 n84 n75 vdd vss nor
Xp86 n86 n85 vdd vss inv
Xp87 n87 n86 n78 vdd vss nor
Xp88 n88 n87 vdd vss inv
Xp89 n89 n88 n80 vdd vss nor
Xp90 n90 n89 vdd vss inv
Xy0 y0 n90 vdd vss buf1
Xp91 n91 a1 n37 vdd vss nand
Xp92 n92 n91 vdd vss inv
Xp93 n93 b1 n37 vdd vss nand
Xp94 n94 n93 vdd vss inv
Xp95 n95 n94 n11 vdd vss nand
Xp96 n96 n94 n95 vdd vss nand
Xp97 n97 n11 n95 vdd vss nand
Xp98 n98 n96 n97 vdd vss nand
Xp99 n99 n92 n98 vdd vss nand
Xp100 n100 n92 n99 vdd vss nand
Xp101 n101 n98 n99 vdd vss nand
Xp102 n102 n100 n101 vdd vss nand
Xp103 n103 n102 n59 vdd vss nand
Xp104 n104 n102 n103 vdd vss nand
Xp105 n105 n59 n103 vdd vss nand
Xp106 n106 n104 n105 vdd vss nand
Xp107 n107 n92 n98 vdd vss nand
Xp108 n108 n107 vdd vss inv
Xp109 n109 n102 n59 vdd vss nand
Xp110 n110 n109 vdd vss inv
Xp111 n111 n108 n110 vdd vss nor
Xp112 n112 n111 vdd vss inv
Xp113 n113 n106 n37 vdd vss nand
Xp114 n114 n113 vdd vss inv
Xp115 n115 a1 b1 vdd vss nand
Xp116 n116 n115 vdd vss inv
Xp117 n117 n116 n15 vdd vss nand
Xp118 n118 n117 vdd vss inv
Xp119 n119 a1 b1 vdd vss nor
Xp120 n120 n119 vdd vss inv
Xp121 n121 n120 n19 vdd vss nand
Xp122 n122 n121 vdd vss inv
Xp123 n123 a1 b1 vdd vss nand
Xp124 n124 a1 n123 vdd vss nand
Xp125 n125 b1 n123 vdd vss nand
Xp126 n126 n124 n125 vdd vss nand
Xp127 n127 n126 n23 vdd vss nand
Xp128 n128 n127 vdd vss inv
Xp129 n129 a1 vdd vss inv
Xp130 n130 n129 n27 vdd vss nand
Xp131 n131 n130 vdd vss inv
Xp132 n132 a0 n31 vdd vss nand
Xp133 n133 n132 vdd vss inv
Xp134 n134 a2 n35 vdd vss nand
Xp135 n135 n134 vdd vss inv
Xp136 n136 n114 n118 vdd vss nor
Xp137 n137 n136 vdd vss inv
Xp138 n138 n137 n122 vdd vss nor
Xp139 n139 n138 vdd vss inv
Xp140 n140 n139 n128 vdd vss nor
Xp141 n141 n140 vdd vss inv
Xp142 n142 n141 n131 vdd vss nor
Xp143 n143 n142 vdd vss inv
Xp144 n144 n143 n133 vdd vss nor
Xp145 n145 n144 vdd vss inv
Xp146 n146 n145 n135 vdd vss nor
Xp147 n147 n146 vdd vss inv
Xy1 y1 n147 vdd vss buf1
Xp148 n148 a2 n37 vdd vss nand
Xp149 n149 n148 vdd vss inv
Xp150 n150 b2 n37 vdd vss nand
Xp151 n151 n150 vdd vss inv
Xp152 n152 n151 n11 vdd vss nand
Xp153 n153 n151 n152 vdd vss nand
Xp154 n154 n11 n152 vdd vss nand
Xp155 n155 n153 n154 vdd vss nand
Xp156 n156 n149 n155 vdd vss nand
Xp157 n157 n149 n156 vdd vss nand
Xp158 n158 n155 n156 vdd vss nand
Xp159 n159 n157 n158 vdd vss nand
Xp160 n160 n159 n112 vdd vss nand
Xp161 n161 n159 n160 vdd vss nand
Xp162 n162 n112 n160 vdd vss nand
Xp163 n163 n161 n162 vdd vss nand
Xp164 n164 n149 n155 vdd vss nand
Xp165 n165 n164 vdd vss inv
Xp166 n166 n159 n112 vdd vss nand
Xp167 n167 n166 vdd vss inv
Xp168 n168 n165 n167 vdd vss nor
Xp169 n169 n168 vdd vss inv
Xp170 n170 n163 n37 vdd vss nand
Xp171 n171 n170 vdd vss inv
Xp172 n172 a2 b2 vdd vss nand
Xp173 n173 n172 vdd vss inv
Xp174 n174 n173 n15 vdd vss nand
Xp175 n175 n174 vdd vss inv
Xp176 n176 a2 b2 vdd vss nor
Xp177 n177 n176 vdd vss inv
Xp178 n178 n177 n19 vdd vss nand
Xp179 n179 n178 vdd vss inv
Xp180 n180 a2 b2 vdd vss nand
Xp181 n181 a2 n180 vdd vss nand
Xp182 n182 b2 n180 vdd vss nand
Xp183 n183 n181 n182 vdd vss nand
Xp184 n184 n183 n23 vdd vss nand
Xp185 n185 n184 vdd vss inv
Xp186 n186 a2 vdd vss inv
Xp187 n187 n186 n27 vdd vss nand
Xp188 n188 n187 vdd vss inv
Xp189 n189 a1 n31 vdd vss nand
Xp190 n190 n189 vdd vss inv
Xp191 n191 a3 n35 vdd vss nand
Xp192 n192 n191 vdd vss inv
Xp193 n193 n171 n175 vdd vss nor
Xp194 n194 n193 vdd vss inv
Xp195 n195 n194 n179 vdd vss nor
Xp196 n196 n195 vdd vss inv
Xp197 n197 n196 n185 vdd vss nor
Xp198 n198 n197 vdd vss inv
Xp199 n199 n198 n188 vdd vss nor
Xp200 n200 n199 vdd vss inv
Xp201 n201 n200 n190 vdd vss nor
Xp202 n202 n201 vdd vss inv
Xp203 n203 n202 n192 vdd vss nor
Xp204 n204 n203 vdd vss inv
Xy2 y2 n204 vdd vss buf1
Xp205 n205 a3 n37 vdd vss nand
Xp206 n206 n205 vdd vss inv
Xp207 n207 b3 n37 vdd vss nand
Xp208 n208 n207 vdd vss inv
Xp209 n209 n208 n11 vdd vss nand
Xp210 n210 n208 n209 vdd vss nand
Xp211 n211 n11 n209 vdd vss nand
Xp212 n212 n210 n211 vdd vss nand
Xp213 n213 n206 n212 vdd vss nand
Xp214 n214 n206 n213 vdd vss nand
Xp215 n215 n212 n213 vdd vss nand
Xp216 n216 n214 n215 vdd vss nand
Xp217 n217 n216 n169 vdd vss nand
Xp218 n218 n216 n217 vdd vss nand
Xp219 n219 n169 n217 vdd vss nand
Xp220 n220 n218 n219 vdd vss nand
Xp221 n221 n206 n212 vdd vss nand
Xp222 n222 n221 vdd vss inv
Xp223 n223 n216 n169 vdd vss nand
Xp224 n224 n223 vdd vss inv
Xp225 n225 n222 n224 vdd vss nor
Xp226 n226 n225 vdd vss inv
Xp227 n227 n220 n37 vdd vss nand
Xp228 n228 n227 vdd vss inv
Xp229 n229 a3 b3 vdd vss nand
Xp230 n230 n229 vdd vss inv
Xp231 n231 n230 n15 vdd vss nand
Xp232 n232 n231 vdd vss inv
Xp233 n233 a3 b3 vdd vss nor
Xp234 n234 n233 vdd vss inv
Xp235 n235 n234 n19 vdd vss nand
Xp236 n236 n235 vdd vss inv
Xp237 n237 a3 b3 vdd vss nand
Xp238 n238 a3 n237 vdd vss nand
Xp239 n239 b3 n237 vdd vss nand
Xp240 n240 n238 n239 vdd vss nand
Xp241 n241 n240 n23 vdd vss nand
Xp242 n242 n241 vdd vss inv
Xp243 n243 a3 vdd vss inv
Xp244 n244 n243 n27 vdd vss nand
Xp245 n245 n244 vdd vss inv
Xp246 n246 a2 n31 vdd vss nand
Xp247 n247 n246 vdd vss inv
Xp248 n248 a4 n35 vdd vss nand
Xp249 n249 n248 vdd vss inv
Xp250 n250 n228 n232 vdd vss nor
Xp251 n251 n250 vdd vss inv
Xp252 n252 n251 n236 vdd vss nor
Xp253 n253 n252 vdd vss inv
Xp254 n254 n253 n242 vdd vss nor
Xp255 n255 n254 vdd vss inv
Xp256 n256 n255 n245 vdd vss nor
Xp257 n257 n256 vdd vss inv
Xp258 n258 n257 n247 vdd vss nor
Xp259 n259 n258 vdd vss inv
Xp260 n260 n259 n249 vdd vss nor
Xp261 n261 n260 vdd vss inv
Xy3 y3 n261 vdd vss buf1
Xp262 n262 a4 n37 vdd vss nand
Xp263 n263 n262 vdd vss inv
Xp264 n264 b4 n37 vdd vss nand
Xp265 n265 n264 vdd vss inv
Xp266 n266 n265 n11 vdd vss nand
Xp267 n267 n265 n266 vdd vss nand
Xp268 n268 n11 n266 vdd vss nand
Xp269 n269 n267 n268 vdd vss nand
Xp270 n270 n263 n269 vdd vss nand
Xp271 n271 n263 n270 vdd vss nand
Xp272 n272 n269 n270 vdd vss nand
Xp273 n273 n271 n272 vdd vss nand
Xp274 n274 n273 n226 vdd vss nand
Xp275 n275 n273 n274 vdd vss nand
Xp276 n276 n226 n274 vdd vss nand
Xp277 n277 n275 n276 vdd vss nand
Xp278 n278 n263 n269 vdd vss nand
Xp279 n279 n278 vdd vss inv
Xp280 n280 n273 n226 vdd vss nand
Xp281 n281 n280 vdd vss inv
Xp282 n282 n279 n281 vdd vss nor
Xp283 n283 n282 vdd vss inv
Xp284 n284 n277 n37 vdd vss nand
Xp285 n285 n284 vdd vss inv
Xp286 n286 a4 b4 vdd vss nand
Xp287 n287 n286 vdd vss inv
Xp288 n288 n287 n15 vdd vss nand
Xp289 n289 n288 vdd vss inv
Xp290 n290 a4 b4 vdd vss nor
Xp291 n291 n290 vdd vss inv
Xp292 n292 n291 n19 vdd vss nand
Xp293 n293 n292 vdd vss inv
Xp294 n294 a4 b4 vdd vss nand
Xp295 n295 a4 n294 vdd vss nand
Xp296 n296 b4 n294 vdd vss nand
Xp297 n297 n295 n296 vdd vss nand
Xp298 n298 n297 n23 vdd vss nand
Xp299 n299 n298 vdd vss inv
Xp300 n300 a4 vdd vss inv
Xp301 n301 n300 n27 vdd vss nand
Xp302 n302 n301 vdd vss inv
Xp303 n303 a3 n31 vdd vss nand
Xp304 n304 n303 vdd vss inv
Xp305 n305 a5 n35 vdd vss nand
Xp306 n306 n305 vdd vss inv
Xp307 n307 n285 n289 vdd vss nor
Xp308 n308 n307 vdd vss inv
Xp309 n309 n308 n293 vdd vss nor
Xp310 n310 n309 vdd vss inv
Xp311 n311 n310 n299 vdd vss nor
Xp312 n312 n311 vdd vss inv
Xp313 n313 n312 n302 vdd vss nor
Xp314 n314 n313 vdd vss inv
Xp315 n315 n314 n304 vdd vss nor
Xp316 n316 n315 vdd vss inv
Xp317 n317 n316 n306 vdd vss nor
Xp318 n318 n317 vdd vss inv
Xy4 y4 n318 vdd vss buf1
Xp319 n319 a5 n37 vdd vss nand
Xp320 n320 n319 vdd vss inv
Xp321 n321 b5 n37 vdd vss nand
Xp322 n322 n321 vdd vss inv
Xp323 n323 n322 n11 vdd vss nand
Xp324 n324 n322 n323 vdd vss nand
Xp325 n325 n11 n323 vdd vss nand
Xp326 n326 n324 n325 vdd vss nand
Xp327 n327 n320 n326 vdd vss nand
Xp328 n328 n320 n327 vdd vss nand
Xp329 n329 n326 n327 vdd vss nand
Xp330 n330 n328 n329 vdd vss nand
Xp331 n331 n330 n283 vdd vss nand
Xp332 n332 n330 n331 vdd vss nand
Xp333 n333 n283 n331 vdd vss nand
Xp334 n334 n332 n333 vdd vss nand
Xp335 n335 n320 n326 vdd vss nand
Xp336 n336 n335 vdd vss inv
Xp337 n337 n330 n283 vdd vss nand
Xp338 n338 n337 vdd vss inv
Xp339 n339 n336 n338 vdd vss nor
Xp340 n340 n339 vdd vss inv
Xp341 n341 n334 n37 vdd vss nand
Xp342 n342 n341 vdd vss inv
Xp343 n343 a5 b5 vdd vss nand
Xp344 n344 n343 vdd vss inv
Xp345 n345 n344 n15 vdd vss nand
Xp346 n346 n345 vdd vss inv
Xp347 n347 a5 b5 vdd vss nor
Xp348 n348 n347 vdd vss inv
Xp349 n349 n348 n19 vdd vss nand
Xp350 n350 n349 vdd vss inv
Xp351 n351 a5 b5 vdd vss nand
Xp352 n352 a5 n351 vdd vss nand
Xp353 n353 b5 n351 vdd vss nand
Xp354 n354 n352 n353 vdd vss nand
Xp355 n355 n354 n23 vdd vss nand
Xp356 n356 n355 vdd vss inv
Xp357 n357 a5 vdd vss inv
Xp358 n358 n357 n27 vdd vss nand
Xp359 n359 n358 vdd vss inv
Xp360 n360 a4 n31 vdd vss nand
Xp361 n361 n360 vdd vss inv
Xp362 n362 a6 n35 vdd vss nand
Xp363 n363 n362 vdd vss inv
Xp364 n364 n342 n346 vdd vss nor
Xp365 n365 n364 vdd vss inv
Xp366 n366 n365 n350 vdd vss nor
Xp367 n367 n366 vdd vss inv
Xp368 n368 n367 n356 vdd vss nor
Xp369 n369 n368 vdd vss inv
Xp370 n370 n369 n359 vdd vss nor
Xp371 n371 n370 vdd vss inv
Xp372 n372 n371 n361 vdd vss nor
Xp373 n373 n372 vdd vss inv
Xp374 n374 n373 n363 vdd vss nor
Xp375 n375 n374 vdd vss inv
Xy5 y5 n375 vdd vss buf1
Xp376 n376 a6 n37 vdd vss nand
Xp377 n377 n376 vdd vss inv
Xp378 n378 b6 n37 vdd vss nand
Xp379 n379 n378 vdd vss inv
Xp380 n380 n379 n11 vdd vss nand
Xp381 n381 n379 n380 vdd vss nand
Xp382 n382 n11 n380 vdd vss nand
Xp383 n383 n381 n382 vdd vss nand
Xp384 n384 n377 n383 vdd vss nand
Xp385 n385 n377 n384 vdd vss nand
Xp386 n386 n383 n384 vdd vss nand
Xp387 n387 n385 n386 vdd vss nand
Xp388 n388 n387 n340 vdd vss nand
Xp389 n389 n387 n388 vdd vss nand
Xp390 n390 n340 n388 vdd vss nand
Xp391 n391 n389 n390 vdd vss nand
Xp392 n392 n377 n383 vdd vss nand
Xp393 n393 n392 vdd vss inv
Xp394 n394 n387 n340 vdd vss nand
Xp395 n395 n394 vdd vss inv
Xp396 n396 n393 n395 vdd vss nor
Xp397 n397 n396 vdd vss inv
Xp398 n398 n391 n37 vdd vss nand
Xp399 n399 n398 vdd vss inv
Xp400 n400 a6 b6 vdd vss nand
Xp401 n401 n400 vdd vss inv
Xp402 n402 n401 n15 vdd vss nand
Xp403 n403 n402 vdd vss inv
Xp404 n404 a6 b6 vdd vss nor
Xp405 n405 n404 vdd vss inv
Xp406 n406 n405 n19 vdd vss nand
Xp407 n407 n406 vdd vss inv
Xp408 n408 a6 b6 vdd vss nand
Xp409 n409 a6 n408 vdd vss nand
Xp410 n410 b6 n408 vdd vss nand
Xp411 n411 n409 n410 vdd vss nand
Xp412 n412 n411 n23 vdd vss nand
Xp413 n413 n412 vdd vss inv
Xp414 n414 a6 vdd vss inv
Xp415 n415 n414 n27 vdd vss nand
Xp416 n416 n415 vdd vss inv
Xp417 n417 a5 n31 vdd vss nand
Xp418 n418 n417 vdd vss inv
Xp419 n419 a7 n35 vdd vss nand
Xp420 n420 n419 vdd vss inv
Xp421 n421 n399 n403 vdd vss nor
Xp422 n422 n421 vdd vss inv
Xp423 n423 n422 n407 vdd vss nor
Xp424 n424 n423 vdd vss inv
Xp425 n425 n424 n413 vdd vss nor
Xp426 n426 n425 vdd vss inv
Xp427 n427 n426 n416 vdd vss nor
Xp428 n428 n427 vdd vss inv
Xp429 n429 n428 n418 vdd vss nor
Xp430 n430 n429 vdd vss inv
Xp431 n431 n430 n420 vdd vss nor
Xp432 n432 n431 vdd vss inv
Xy6 y6 n432 vdd vss buf1
Xp433 n433 a7 n37 vdd vss nand
Xp434 n434 n433 vdd vss inv
Xp435 n435 b7 n37 vdd vss nand
Xp436 n436 n435 vdd vss inv
Xp437 n437 n436 n11 vdd vss nand
Xp438 n438 n436 n437 vdd vss nand
Xp439 n439 n11 n437 vdd vss nand
Xp440 n440 n438 n439 vdd vss nand
Xp441 n441 n434 n440 vdd vss nand
Xp442 n442 n434 n441 vdd vss nand
Xp443 n443 n440 n441 vdd vss nand
Xp444 n444 n442 n443 vdd vss nand
Xp445 n445 n444 n397 vdd vss nand
Xp446 n446 n444 n445 vdd vss nand
Xp447 n447 n397 n445 vdd vss nand
Xp448 n448 n446 n447 vdd vss nand
Xp449 n449 n434 n440 vdd vss nand
Xp450 n450 n449 vdd vss inv
Xp451 n451 n444 n397 vdd vss nand
Xp452 n452 n451 vdd vss inv
Xp453 n453 n450 n452 vdd vss nor
Xp454 n454 n453 vdd vss inv
Xp455 n455 n448 n37 vdd vss nand
Xp456 n456 n455 vdd vss inv
Xp457 n457 a7 b7 vdd vss nand
Xp458 n458 n457 vdd vss inv
Xp459 n459 n458 n15 vdd vss nand
Xp460 n460 n459 vdd vss inv
Xp461 n461 a7 b7 vdd vss nor
Xp462 n462 n461 vdd vss inv
Xp463 n463 n462 n19 vdd vss nand
Xp464 n464 n463 vdd vss inv
Xp465 n465 a7 b7 vdd vss nand
Xp466 n466 a7 n465 vdd vss nand
Xp467 n467 b7 n465 vdd vss nand
Xp468 n468 n466 n467 vdd vss nand
Xp469 n469 n468 n23 vdd vss nand
Xp470 n470 n469 vdd vss inv
Xp471 n471 a7 vdd vss inv
Xp472 n472 n471 n27 vdd vss nand
Xp473 n473 n472 vdd vss inv
Xp474 n474 a6 n31 vdd vss nand
Xp475 n475 n474 vdd vss inv
Xp476 n476 n456 n460 vdd vss nor
Xp477 n477 n476 vdd vss inv
Xp478 n478 n477 n464 vdd vss nor
Xp479 n479 n478 vdd vss inv
Xp480 n480 n479 n470 vdd vss nor
Xp481 n481 n480 vdd vss inv
Xp482 n482 n481 n473 vdd vss nor
Xp483 n483 n482 vdd vss inv
Xp484 n484 n483 n475 vdd vss nor
Xp485 n485 n484 vdd vss inv
Xy7 y7 n485 vdd vss buf1
Xcy carry n454 vdd vss buf1
Xp486 n486 n90 n147 vdd vss nor
Xp487 n487 n486 vdd vss inv
Xp488 n488 n487 n204 vdd vss nor
Xp489 n489 n488 vdd vss inv
Xp490 n490 n489 n261 vdd vss nor
Xp491 n491 n490 vdd vss inv
Xp492 n492 n491 n318 vdd vss nor
Xp493 n493 n492 vdd vss inv
Xp494 n494 n493 n375 vdd vss nor
Xp495 n495 n494 vdd vss inv
Xp496 n496 n495 n432 vdd vss nor
Xp497 n497 n496 vdd vss inv
Xp498 n498 n497 n485 vdd vss nor
Xp499 n499 n498 vdd vss inv
Xp500 n500 n499 vdd vss inv
Xzz zero n500 vdd vss buf1
.ends alu8
