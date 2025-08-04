#!/usr/bin/env ruby

require_relative 'lib/tello'

begin
  puts "[info] initializing tello..."
  drone = Tello::Tello.new

  puts "[info] waiting for initialization to complete..."
  puts "[info] starting flight sequence..."

  commands = [
    { cmd: 'takeoff', desc: 'taking off' },
    { cmd: 'up 30', desc: 'ascending 30cm' },
    { cmd: 'up 30', desc: 'ascending another 30cm' },
    { cmd: 'down 60', desc: 'descending 60cm' },
    { cmd: 'land', desc: 'landing' }
  ]

  commands.each do |command|
    puts "#{command[:desc]}..."
    response = drone.execute(command[:cmd])
    puts "[info] response: #{response}"
    sleep 2
  end

  puts "[info] flight sequence complete"

rescue => e
  puts "[error] #{e.message}"
  puts e.backtrace.join("\n")
end
