# Run inside Magic with a compatible PDK technology already loaded.
# INPUT_GDS must be a placed and routed GDS produced by a physical design flow.
if {![info exists env(INPUT_GDS)]} { error "Set INPUT_GDS to the routed ALU GDS" }
gds read $env(INPUT_GDS)
load alu8
select top cell
expand
drc check
drc catchup
puts "DRC errors in selected cell: [drc count total]"
save alu8
extract all
quit -noprompt
