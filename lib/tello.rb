require_relative 'client'
require_relative 'transport'

module Tello
  class Tello
    TELLO_IP = '192.168.10.1'
    COMMAND_PORT = 8889

    def initialize(client: Client.new, transport: nil)
      @client = client
      @transport = transport || Transport.new(TELLO_IP, COMMAND_PORT)
      @ready = false

      # initialize sdk, wait for confirmation, then delay
      init_sdk
      sleep 10
      @ready = true
    end

    def execute(command)
      raise '[error] not ready - still initializing' unless @ready

      response = @transport.send(command.to_s)
      response
    end

    def init_sdk
      response = @transport.send('connect')
      raise '[error] sdk_init_failed=#{response}' unless response == 'ok'
      @initialized = true
    end
  end
end
