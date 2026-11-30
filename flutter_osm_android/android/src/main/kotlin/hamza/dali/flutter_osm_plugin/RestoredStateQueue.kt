package hamza.dali.flutter_osm_plugin

/**
 * Restored per-view state, kept until the owning session registers: Android
 * restores an activity before Flutter re-creates its platform views. Each
 * view's state is handed out exactly once.
 */
internal class RestoredStateQueue<S : Any> {
    private val pending = HashMap<Int, S>()

    fun offer(viewId: Int, state: S) {
        pending[viewId] = state
    }

    fun take(viewId: Int): S? = pending.remove(viewId)

    val isEmpty: Boolean get() = pending.isEmpty()
}
