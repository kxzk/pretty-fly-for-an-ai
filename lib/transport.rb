module Tello
  class Transport
    def initialize(host, port)
      @host = host
      @port = port
      @socket = UDPSocket.new
      @socket.bind('0.0.0.0', port)
    end

    def send(message)
      @socket.send(message, 0, @host, @port)
      @socket.recvfrom(1024).first
    end

    def close
      @socket.close
    end
  end
end
