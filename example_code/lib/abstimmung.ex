defmodule Abstimmung do
  def starten do
    # Prozess Starten mit 'leerem' State (leere Map)
    spawn(fn -> sammeln(%{}) end)
  end

  # Private Funktion
  defp sammeln(stand) do
    # warten, bis der Prozess eine Nachricht erhält
    receive do
      # Pattern Matching, sprache wird zu Erlang/Elixir
      {:stimme, sprache} ->
        # Rekursiv wieder Sammeln aufrufen -> auf nächste Nachricht warten
        sammeln(Map.update(stand, sprache, 1, fn anzahl -> anzahl + 1 end))

      # Bei Abschluss wird nicht mehr Rekursiv die sammeln Funktion aufgerufen
      {:abschluss, absender, ref} ->
        # Rückmeldung mit aktuellem State
        send(absender, {ref, stand})
    end
  end

  def abschliessen(pid) do
    # eindeutige Response-Ref erzeugen
    ref = make_ref()

    # Message an Abstimmungs-Prozess senden (mit aktuellem PID und Response-Ref)
    send(pid, {:abschluss, self(), ref})

    # Auf Antwort vom Abstimmungsprozess warten (muss Response-Ref matchen)
    receive do
      {^ref, stand} -> stand
    after
      5_000 -> raise "Der Abstimmungsprozess hat nicht geantwortet"
    end
  end
end
