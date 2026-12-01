Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB780606A680
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 22:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=YinYU2CJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ms0xSJcb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9506140566;
	Tue,  1 Dec 2026 22:20:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QJMJkS8MPvmF; Tue,  1 Dec 2026 22:20:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5BE324059A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796163647;
	b=E3duw5H15oZzRD0y9cWQFZPYgPz9JG8y92f6gQJ7WMqBAM7vGzuG37vaLSbkd3OWcmAw
	 u/yKrkkMhtOOQQXFCFaTuB952N4pflD01FywzoSqmW7M6D7SzcaYFpcbrljGVCDFCVYJB
	 gZt2rtDrFb3vnsQwjX0+ueBrv8bI0Xaf8QUXUg+QKBSRlpPFKRH0rlXDD1qvjUJrB0+rh
	 1L7T/jJoqPDY7kRzJOU7lg904LIRKFl7OJygT8KeoMTeIPioOoxIn9ZnxZi8ylNKl+xil
	 Ojb2FcglWEG/dE+PHZt34c8XGSAo5PTqbgQrMrOpjTQ4vAbpsnt6w1Sp7xAPfJ5UYJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796163647;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=I6v778FizIMIkBGq+Pdb9+nB6a5TLqDPbk69RnP9/4U=;
	b=Ev1yxwdd3Cfnja3aRL3dane71N1FTAJ/GtO/gdXXTIHbA9rPt/7zRk2ni7HHpqAAxE9W
	 aGn2sWFoLq53thNQPZQGzuj9zRtTvFuIR+p84x/uUTMFHXRRFei/oG0cYhuujjWpAWY7d
	 WgOlXiDo6DNRw+rp+Bp95617yWUj3k1W+QLr6HVZsEQBHUcYPXx06VKa6cU6j+6/DPLsz
	 XhGiCLsJYEBJixFzqQE1Fsft2sQV41Pxh8MQbFsoV2N91EtP3+qvqZMIxh6V0HMpu85yP
	 kn+PaG6wK7RbKxC/b8mQsDSU7du74CcbakcUKqTVj4AUCMPKlLS5+78wfGArd+oc/8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796163647;
	bh=I6v778FizIMIkBGq+Pdb9+nB6a5TLqDPbk69RnP9/4U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YinYU2CJdvSV8vkr5jilldb9XZnBnqM5q04t5RViDxzV550leErfZjoGK//tOr+4G
	 4wFZ45hj9gaNuk+nMyez/163BjCxiCzDdzjDAesmVFswh5B7hVtqLaHNeakCX8Nur8
	 1aEl5a6fSu6401zDDeJzswSDBs8aswJXYTDYdPvnu8/z2sNPa93ZbjKgtjZgCiOccZ
	 GHDirbw4+u0Lb0XW3Af6STtlWV+C1hRr7G6+tHwgZXXptiZ+nONA/XiHaT68oAeLvy
	 I4s7FWdrY9mff0ipLJ64fQPceywRImnvI5DwT+3yWhek27VaXQIN02MGSdD17fxaxm
	 iww80QpzLlnfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5BE324059A;
	Tue,  1 Dec 2026 22:20:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E7C8C4C2
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 22:20:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DA0D981EBD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 22:20:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bA82eggap4ZO for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 22:20:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C487E81EAE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=ms0xSJcb
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C487E81EAE
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 22:20:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 05E7C40316;
 Tue,  1 Dec 2026 22:20:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8862D1F00899;
 Tue,  1 Dec 2026 22:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796163642;
 bh=I6v778FizIMIkBGq+Pdb9+nB6a5TLqDPbk69RnP9/4U=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=ms0xSJcbzaa2qXhnP69IL72wJIvzq+a2s6Ua/uVsChS2Cu/vsti9DrU2NUA12H3Mg
 ImX2xZogr7Zns+YV4ehJ3c4uhBTkjBCvQPVEQXB/UI5OWXKpw6VwI9uGwRe90Zb/4s
 dchklnpXaBaQZCnvnWmyAaZnl0Yh1bVGRUnWam38a8Ay8xPG36vUlguHx6hTzBoqXX
 EyryRfF2TJqtPOTYnomNX+cqPfup6nmP3ooeeoXLXZvQn5hcEvDtZSqvBiVR+ZlJCc
 GWRr66h71wioMyMD8CcWY3nl1KBnrf2TkmUan8+I8dcDT7dhBcoDrLQ1acTiHEKWy7
 mkTzEG3nn6nBw==
Subject: Re: [PATCH net v6 6/7] igb: resume the device before changing XDP or
 XSK settings
From: netdev-bot+sashiko@kernel.org
To: antonio@mandelbit.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 janislacis06@gmail.com, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
 john.fastabend@gmail.com, sdf@fomichev.me, sriram.yagnaraman@ericsson.com,
 kurt@linutronix.de, maciej.fijalkowski@intel.com, hkallweit1@gmail.com,
 joe@dama.to, rafael@kernel.org, sven.auhagen@voleatech.de,
 netdev@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 01 Dec 2026 22:20:41 +0000
Message-ID: <179616364113.3146.14418828915964343531@kernel.org>
In-Reply-To: <20261130213740.3323814-7-antonio@mandelbit.com>
References: <20261130213740.3323814-7-antonio@mandelbit.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 (2) · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch uses `desc != NULL` (plus `!netif_device_present()` in
  igb_xdp_setup) to decide that the queues are live and the NAPIs…
- [Medium] The commit message names the root cause as '__igb_resume()
  rebuilds the queue counts and the rings without RTNL', but the fix…
- [Medium] The patch deliberately ignores the return value of
  pm_runtime_get_sync() in igb_xdp().
- [Medium] igb: broken failed-resume and 3K-buffer checks in
  igb_xdp_setup()

Pre-existing issues:
- [High] This bug predates the patch, but the patch fixes the same bug
  class for igb_xdp() only.
- [High] This bug predates the patch, but the new guard does not cover
  it.

--

igb: resume the device before changing XDP or XSK settings

This commit holds a runtime PM reference for the duration of igb_xdp(),
so the rings exist while XDP and XSK settings are changed. It also adds
checks to igb_xdp_setup(), igb_xsk_pool_enable() and
igb_xsk_pool_disable(). These checks leave alone rings that have no
resources after a failed resume.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 11c136d7bea75..79652ccbfdf00 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -2909,6 +2909,16 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
>  		}
>  	}
>  
> +	/* After a failed resume the device is detached and its rings have no
> +	 * resources: only update the software state, and don't add a program
> +	 */
> +	if (running && !netif_device_present(dev) &&
> +	    (!adapter->num_rx_queues || !adapter->rx_ring[0]->desc)) {
> +		if (prog && !adapter->xdp_prog)
> +			return -ENODEV;
> +		running = false;
> +	}

[Severity: Medium]
Is this check in the right place, and is running the right condition
to gate it on?

It only runs when netif_running(dev) is true. __igb_shutdown() calls
igb_clear_interrupt_scheme() even when the interface is down, so if the
interface is down when __igb_resume() fails, adapter->num_rx_queues is
still 0. The frame size loop above then runs zero times and this check
is skipped. A new program therefore gets attached to a detached device
without any MTU validation.

The opposite case is also possible. IGB_RING_FLAG_RX_3K_BUFFER is only
set by igb_set_rx_buffer_len() from igb_configure_rx(). It is not set
when igb_init_interrupt_scheme() allocates the rings. __igb_resume()
reallocates the rings, but it doesn't reach igb_configure() when the
interface is down. It also doesn't get there when __igb_open() fails in
igb_setup_all_tx_resources() or igb_setup_all_rx_resources(). On
PAGE_SIZE < 8192, igb_rx_bufsz() then returns 2048 instead of 3072.

With a program attached and an MTU that needs 3K buffers, the frame
size loop then returns -EINVAL before this check is reached, even when
prog is NULL. Removing or replacing the program fails.
dev_xdp_uninstall() ignores that error at unregister time, so the
reference held in adapter->xdp_prog is never dropped. Isn't that the
leak this check is meant to avoid?

The down case can now be hit after a successful resume too. igb_xdp()
resumes the device, so the loop no longer sees num_rx_queues == 0.

igb_xsk_pool_enable() has a similar gap. Its new check only refuses
when netif_running(netdev) is true. If the interface is closed after
__igb_open() failed during resume, a pool can still be enabled on a
detached device whose rings have no resources.

Would it work to do the failed-resume check before the frame size
loop, base it on netif_device_present() rather than running, and only
validate the ring buffer sizes when a program is being added? Or should
the loop compute the buffer size the way igb_set_rx_buffer_len() does,
instead of reading ring flags that only igb_configure_rx() sets?

[Severity: High]

Does this guard cover a device that PCI error recovery has detached?
igb_io_error_detected() detaches the device and calls igb_down(), but it
leaves the rings and IRQs allocated:

igb_io_error_detected() {
	...
	netif_device_detach(netdev);

	if (state == pci_channel_io_perm_failure)
		return PCI_ERS_RESULT_DISCONNECT;

	rtnl_lock();
	if (netif_running(netdev))
		igb_down(adapter);
	rtnl_unlock();

	pci_disable_device(pdev);
	...
}

In that state the device is RPM_ACTIVE, so pm_runtime_get_sync() returns
immediately. rx_ring[0]->desc is non-NULL, so running stays true. When a
program is added or removed, igb_close() does nothing because the device
isn't present:

int igb_close(struct net_device *netdev)
{
	if (netif_device_present(netdev) || netdev->dismantle)
		return __igb_close(netdev, false);
	return 0;
}

igb_open() then runs __igb_open() a second time on live rings. Isn't this
the same double open the commit message describes?

The second open overwrites and leaks the descriptor DMA memory and
buffer_info. With MSI-X, igb_request_msix() fails because the vectors are
still requested. The fallback in igb_request_irq() then calls
igb_clear_interrupt_scheme(). That frees q_vectors that the registered
ring IRQ handlers still use as dev_id.

The error path leaves tx_buffer_info and desc NULL and ring->dma stale,
and igb_xdp_setup() still returns 0. Later,
igb_io_resume()->igb_up()->igb_configure_tx_ring() writes the stale dma
into TDBAL/TDBAH and calls memset() on the NULL tx_buffer_info with RTNL
held.

The new XSK checks have the same gap. In igb_xsk_pool_disable(), and in
igb_xsk_pool_enable() when XDP is enabled, the desc test passes:

	if_running = netif_running(adapter->netdev) &&
		     igb_xdp_is_enabled(adapter) &&
		     qid < adapter->num_rx_queues && rx_ring->desc;

igb_txrx_ring_disable() then calls napi_disable() on a NAPI that
igb_down() already disabled. Wouldn't that wait forever with RTNL held?

igb_down() sets __IGB_DOWN on both the failed-resume path and the AER
path. Would testing __IGB_DOWN cover this case? Always skipping the
close/open pair on a detached device might also work.

[Severity: High]

This is a pre-existing issue, but this guard also requires
!netif_device_present(). Because of that, it doesn't catch the state left
when the igb_open() call at the end of igb_xdp_setup() fails:

	if (running)
		igb_open(dev);

	return 0;

__igb_open() can fail in igb_setup_all_tx_resources(),
igb_setup_all_rx_resources() or igb_request_irq(). Its error path frees
the rings, so desc becomes NULL, and it returns before napi_enable(). The
interface stays IFF_UP and present, and the NAPIs stay disabled from the
earlier igb_down().

On the next program add or remove, running and need_reset are both true,
and igb_close()->__igb_close()->igb_down() calls napi_disable() on the
already disabled NAPIs. Can napi_disable_locked() then loop forever on
NAPIF_STATE_SCHED with RTNL held? "ip link set down" looks like it would
hang the same way.

The new XSK checks treat netif_running() && !desc as "no resources" no
matter whether the device is present. Should igb_xdp_setup() match them?
Should the igb_open() error also be returned to the caller?

> +
>  	old_prog = xchg(&adapter->xdp_prog, prog);
>  	need_reset = (!!prog != !!old_prog);

[ ... ]

> @@ -2943,16 +2953,29 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
>  static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
>  {
>  	struct igb_adapter *adapter = netdev_priv(dev);
> +	int err;
> +
> +	/* The rings only exist while the device is resumed, and resuming
> +	 * rebuilds them without RTNL. If resuming fails, igb_xdp_setup() and
> +	 * igb_xsk_pool_setup() find the device down.
> +	 */
> +	pm_runtime_get_sync(&adapter->pdev->dev);

[Severity: Medium]

The commit message gives the cause as "__igb_resume() rebuilds the queue
counts and the rings without RTNL". Does pm_runtime_get_sync() also
serialise against system resume?

On system resume, igb_resume()->__igb_resume(dev, false) still rebuilds
the rings before it takes RTNL:

	if (igb_init_interrupt_scheme(adapter, true)) {
	...
	if (!rpm)
		rtnl_lock();

igb_set_interrupt_capability() sets adapter->num_rx_queues before
igb_alloc_q_vectors() fills adapter->rx_ring[]. The device is RPM_ACTIVE
at that point, so pm_runtime_get_sync() returns 1 immediately.

Kernel contexts that aren't frozen can still call ndo_bpf under RTNL in
that window. One example is xp_release_deferred() on system_wq, which
does rtnl_lock() and then xp_clear_dev().

Could such a caller see num_rx_queues > 0 while rx_ring[qid] is still
NULL? It would then dereference NULL through rx_ring->desc in
igb_xsk_pool_disable(), or through igb_rx_bufsz(ring) and
adapter->rx_ring[0]->desc in igb_xdp_setup().

[Severity: Medium]

The return value of pm_runtime_get_sync() is ignored because, after a
failed resume, the callees "find the device down". Does that state stay
the same for the rest of igb_xdp()?

__igb_resume() can fail with -EBUSY or -EAGAIN, for example from the
shared legacy request_irq() fallback in igb_request_irq(). rpm_callback()
treats those errors as transient, and the device goes back to
RPM_SUSPENDED.

The usage count held by igb_xdp() doesn't stop another rpm_resume() from
a context that doesn't take RTNL, such as writing "on" to power/control or
igb_rpm_retry_task().

That resume runs igb_runtime_resume()->__igb_resume(dev, true) without
RTNL. It re-runs igb_init_interrupt_scheme(), allocates desc and enables
NAPI. Meanwhile igb_xdp_setup() or igb_xsk_pool_*() read num_rx_queues,
rx_ring[] and desc without a lock.

Could the "no resources, don't touch NAPI" decision go stale here? Ring
memory could also be reinitialised under the reader, or program updates
could land on rings that are being replaced.

[Severity: High]

This isn't a bug introduced by this patch, but igb_xdp() is the only ndo
that this patch resumes. Do igb_change_mtu() and
igb_set_features()->igb_reinit_locked()/igb_reset() have the same problem
on a runtime suspended device?

While the device is runtime suspended, igb_free_q_vectors() has set
num_rx_queues, num_tx_queues and num_q_vectors to 0 and cleared
adapter->q_vector[]. netif_running() is still true. In igb_change_mtu():

	if (igb_xdp_is_enabled(adapter)) {
		int i;

		for (i = 0; i < adapter->num_rx_queues; i++) {
	...
	if (netif_running(netdev))
		igb_down(adapter);
	...
	if (netif_running(netdev))
		igb_up(adapter);

The XDP frame size loop runs zero times, so igb_change_mtu() accepts an
MTU that igb_xdp_setup() would reject.

Without MSI-X, igb_up() calls igb_assign_vector(adapter->q_vector[0], 0)
with a NULL q_vector. Is that a NULL dereference with RTNL held?

With MSI-X, igb_up() clears __IGB_DOWN while num_tx_queues is 0.
igb_xdp_xmit() only checks __IGB_DOWN before it calls
igb_xdp_tx_queue_mapping():

	if (r_idx >= adapter->num_tx_queues)
		r_idx = r_idx % adapter->num_tx_queues;

Can an XDP_REDIRECT into igb then divide by zero?

igb_down() also reads the registers of a device in D3. If those reads
return all-ones, igb_rd32() sets hw->hw_addr to NULL and warns.
__igb_resume() never restores hw_addr, so the NIC looks like it stays
unusable until the driver is reloaded.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130213740.3323814-1-antonio%40mandelbit.com
