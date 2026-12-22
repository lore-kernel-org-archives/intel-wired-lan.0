Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77051606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 00:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5oU8SwwF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eun6c6pC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5444F40540;
	Tue, 22 Dec 2026 00:31:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OWbkiKST18V0; Tue, 22 Dec 2026 00:31:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 38C9440543
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797899483;
	b=PGbzb4a0MwhWmP1pEAFogoBWSnDyBAJ68dB4iS+SilIYSKIeQ9OQKwf+giJupm15MZsA
	 YPr+MzVl7n47qA0Jh2k/mH/soefSoymsiLIGzUr/R5GXe+N+ogL2LxEZkk34mj6PXfBCS
	 w/4K5pG9ZIVBSw1vtSoqN3ueCvMqy1FlW41qp7Ul5Hqg8BI1lDahom+r2iOz3OP3SRrWY
	 P4o9lSIa7+7u0jp1o/yonkTSy5MVhcZdf/wRV1YSpFHrNPHR5uaF2rbKBLWrsI1KS11w0
	 h/o+2WgrtTQUgS8xf7rnjvU0F3TcylNNucNsO/xjw31kpCh/4aJdpu2YqYDQYGyEjiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899483;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=unyJF3yxXYaXsTxi0jRcmyGea5Z44zr2044vdpApHrY=;
	b=oM1TAYM59k+Lv6LdB2uQ2Vc4yKtqvu3SqhSg1z0HHa+GN858dtHm5AsK9yqtoHg6CaQj
	 0LNqRAAMg7zll9hknK+BDKx+xoKr01hA2K38aSVWCDRspyJZglP/pgS4uWA/e4XSGdgwo
	 G09Vp9K7vll5JPmaKqfOkmYYjhbqlH66YN5LFNWiMqLnChuUk2zlDUrZvI1eyMNfEW4Sm
	 gc7/wj8GAuZeLIuAY3uGGuO2UFB/SeRsLlodywJMvTrvTUAujoUN/WhE2bRr7EozFNS4F
	 ZDYsCxHlqBNvxtj8FZCs/FZEPfXYf8LOvYY88teCXFk86ZmZA+45XYX1uaUbFCeH7KQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eun6c6pC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797899483;
	bh=unyJF3yxXYaXsTxi0jRcmyGea5Z44zr2044vdpApHrY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=5oU8SwwF7IDANNqyj7WrzMlFBG4Pko6f9gvy3SusCWgD7+EFujAaIPz/7XrW/wjIw
	 zWdYEH7kZCHPJGpeG6+Nczi28RYV0ETZD+iSgCWADR6umCT9djVvCHPyCWC3wRde10
	 xs9m5G5xjb4/QIouQiN9pivYV8uzQ10e2Ft86ViRezgNm4TRJqJjcW7Q1pCfkCOpcg
	 BkiFiWIWCU2DEMuXlHLZ/UqDJCYC7vO8o+vKXYHjU2fLnxVBHvw+jIfWj8ttLACKG3
	 vRmgTV9m3bgMNY+MfXPBMFWtkMRNGEwlVCRsYToH9HTHH1kzv8BPjuhgLlG/krrFR/
	 AtmMYQYWlzUkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 38C9440543;
	Tue, 22 Dec 2026 00:31:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CF155D3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 00:31:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C42AC40543
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 00:31:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oACNwyvhnp2e for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 00:31:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 829EB40540
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Eun6c6pC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 829EB40540
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 00:31:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 60B304113D;
 Tue, 22 Dec 2026 00:31:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EEC21F000D9;
 Tue, 22 Dec 2026 00:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797899479;
 bh=unyJF3yxXYaXsTxi0jRcmyGea5Z44zr2044vdpApHrY=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=Eun6c6pC2JQya73nltXv9NRLzvw77OZcXdGnWF2AafKOnMbnW1eO8BqqG7BVGSBtP
 zDHcBU1kCkiheHJafSJHmXTWY4J+Nacc9hQDSphx1fNekTy1zcltNBRdBLBvVmYpVW
 +OqJDe9nooBXKTiiaaY8vBDoayKduUrc5xO+9gccmYUenxR+0dtIvR+z7Fy9GdxxJd
 ts/cw5sMRMQhRn/jdHht1N5WshDm8sc4fRFzJ93KU8MWHYJ0+aIP6yfhgljWOwycG/
 fb5HxWaHtj12XJacv/diFBsdYWXYAeZ0WajtlZepyZmHvgPHSwFSW5oEM8gcc9oqzL
 zM0dPVZ5nw++A==
Subject: Re: [PATCH net] i40e: free the armed xdp_buff when cleaning the Rx
 ring
From: netdev-bot+sashiko@kernel.org
To: mschmidt@redhat.com
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 tirthendu.sarkar@intel.com
Date: Tue, 22 Dec 2026 00:31:18 +0000
Message-ID: <179789947811.3133.8315875101410980025@kernel.org>
In-Reply-To: <20261218001350.424270-1-mschmidt@redhat.com>
References: <20261218001350.424270-1-mschmidt@redhat.com>
X-sashiko-severity: Critical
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 1 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] The fix is incomplete on the ethtool -G path that the commit
  message names, and on that path it now frees a page that is still…
- [High] This patch adds a new premature page free on the error-unwind
  path of i40e_set_ringparam().
- [Medium] The commit message and the new code comment in
  i40e_clean_rx_ring() misstate the pre-patch behaviour.

--

i40e: free the armed xdp_buff when cleaning the Rx ring

This patch makes i40e_clean_rx_ring() return a pending multi-buffer
rx_ring->xdp_ctx.xdp with xdp_return_buff() before it drains the Rx ring
slots, and then clears xdp.data. The goal is to stop a stale armed
xdp_buff from surviving ring teardown and causing a use-after-free on the
first frame received afterwards.

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> index 7f68adb5109b0..0fa7b0ce66a61 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> @@ -1470,6 +1470,19 @@ void i40e_clean_rx_ring(struct i40e_ring *rx_ring)
>  	if (!rx_ring->rx_bi)
>  		return;
>  
> +	/* Return the buffer of a multi-buffer packet whose remaining
> +	 * descriptors were never processed.  i40e_clean_rx_irq() can exit
> +	 * mid-packet ("if (!size) break") and keeps the state across polls
> +	 * by design; after this function frees the ring buffers the armed
> +	 * xdp_buff would point into freed memory, so drop it first.
> +	 * xdp_return_buff() consumes the pending handoff references so the
> +	 * slot drain below returns the pages exactly once.
> +	 */

[Severity: Medium]
Is this an accurate description of the code before this patch? The commit
message says:

  "i40e_clean_rx_ring() frees every Rx buffer page - including the first
  buffer of the pending packet - but leaves the armed xdp_buff pointing
  into the freed page."

The comment above also says the armed xdp_buff "would point into freed
memory".

For every buffer of a pending packet, i40e_get_rx_buffer() does:

	rx_buffer->pagecnt_bias--;

The bias is only restored or flipped at the end-of-packet descriptor, in
i40e_process_rx_buffs()/i40e_put_rx_buffer(). So the drain in
i40e_clean_rx_ring():

		__page_frag_cache_drain(rx_bi->page, rx_bi->pagecnt_bias);

leaves one reference on the head page and on each registered frag page.
Before this patch those pages look leaked rather than freed. The
use-after-free seen before the patch would then come from the later
misprocessing on the reset ring, or from the ethtool -G copy-back. It
would not come from i40e_clean_rx_ring() freeing the head page.

The last sentence of the new comment ("consumes the pending handoff
references so the slot drain below returns the pages exactly once") also
describes a leak, not a free.

Could the commit message and the comment describe the page leak this patch
also fixes? Could they also mention that the patch now frees pages that
other copies of the armed xdp_buff may still reference, such as the
i40e_set_ringparam() clones?

> +	if (rx_ring->xdp_ctx.xdp.data) {
> +		xdp_return_buff(&rx_ring->xdp_ctx.xdp);
> +		rx_ring->xdp_ctx.xdp.data = NULL;
> +	}

[Severity: Critical]
Does this fully handle the ethtool -G case that the commit message names?
In i40e_set_ringparam(), each live Rx ring is struct-copied into a clone
while the netdev and NAPI are still running:

drivers/net/ethernet/intel/i40e/i40e_ethtool.c:i40e_set_ringparam() {
    ...
			/* clone ring and setup updated count */
			rx_rings[i] = *vsi->rx_rings[i];
			rx_rings[i].count = new_rx_count;
			...
			rx_rings[i].desc = NULL;
			rx_rings[i].rx_bi = NULL;
			/* Clear cloned XDP RX-queue info before setup call */
			memset(&rx_rings[i].xdp_rxq, 0, sizeof(rx_rings[i].xdp_rxq));
    ...
}

xdp_ctx is copied as-is. If the live ring is in the middle of a chained
frame, the clone keeps xdp_ctx.xdp.data and data_hard_start pointing at
the live ring's pending head page. Then:

i40e_set_ringparam()
  i40e_down(vsi)
    i40e_clean_rx_ring(vsi->rx_rings[i])
      xdp_return_buff(&rx_ring->xdp_ctx.xdp)    <- drops handoff refs
      __page_frag_cache_drain(rx_bi->page, rx_bi->pagecnt_bias)

With this patch, the pending head page and frag pages now go back to the
allocator. After that, the copy-back puts the clone's stale pointer back on
the live ring:

			/* do a struct copy */
			*vsi->rx_rings[i] = rx_rings[i];

i40e_up()->i40e_configure_rx_ring()->xdp_init_buff() only rewrites rxq,
frame_sz and flags, so data and data_hard_start survive.

Two outcomes seem possible:

First, on the first received frame, the "if (!xdp->data)" check in
i40e_clean_rx_irq() is false. i40e_add_xdp_frag() then writes
skb_shared_info into the freed page, and i40e_build_skb() builds an skb
over it at end of packet. That matches the KASAN signature in the commit
message.

Second, if no frame arrives before the next i40e_clean_rx_ring() (ifdown,
another ethtool -G, or a PF reset), the new xdp_return_buff() runs on the
restored stale pointer. It then calls page_frag_free() a second time on a
page that may already have been reallocated.

Before this patch, the same case left the page leaked but still allocated,
because the drain kept the handoff reference.

Would it make sense to clear ring->xdp_ctx.xdp.data in
i40e_configure_rx_ring(), or in the clone before the copy-back?

[Severity: High]
Can the error unwind in i40e_set_ringparam() now drop page references that
the clone does not own?

The clone's xdp_ctx.xdp is a copy of the live ring's. That includes data,
the frags flag, and the rxq pointer. The rxq pointer still refers to the
live ring's registered MEM_TYPE_PAGE_SHARED xdp_rxq, because the memset
only clears the clone's embedded xdp_rxq.

i40e_setup_rx_descriptors() gives the clone a non-NULL rx_bi. If
i40e_alloc_rx_buffers() fails for a clone, or descriptor setup fails for a
later clone, the unwind runs:

rx_unwind:
			if (err) {
				do {
					i40e_free_rx_resources(&rx_rings[i]);
				} while (i--);

i40e_free_rx_resources(&rx_rings[i])
  i40e_clean_rx_ring(&rx_rings[i])
    xdp_return_buff(&rx_ring->xdp_ctx.xdp)
      __xdp_return(..., MEM_TYPE_PAGE_SHARED, ...)
        page_frag_free()

Those pages belong to the pending packet of the live ring, which is still
running. If NAPI finished the packet after the snapshot, they belong to
the skb built from it.

Wouldn't this leave the page refcount one lower than the driver's
pagecnt_bias accounting expects? That could free the page early while the
live ring or the stack still uses it, or underflow the refcount in a later
__page_frag_cache_drain() or page_frag_free().

Before this patch, i40e_clean_rx_ring() never touched xdp_ctx, so this
path is new.

> +
>  	if (xdp_rxq_info_is_reg(&rx_ring->xdp_rxq))
>  		xdp_rxq_info_unreg(&rx_ring->xdp_rxq);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218001350.424270-1-mschmidt%40redhat.com
