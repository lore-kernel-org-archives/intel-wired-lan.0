Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20396606A32A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 06:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=jpkpR6Sh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJhM2NnZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EB26E8096A;
	Mon, 30 Nov 2026 06:02:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LNvFvlB37Qip; Mon, 30 Nov 2026 06:02:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1A60A80B9D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796018536;
	b=O3/bqGAt4e+JfxJkBag/YN9RhC+8O/nrTDn6DtJR9CVdI3ltb1inXwW0pL0dhKFNkr8Y
	 zu6AF3xKQoqaL1EUqE4l7TW9HOoOh8wnW8LmLOoYJ95OvdtNwO2N1UmwGtSZ8smOk92xa
	 3mgX87QTpYfE+qs3/7gGyA2CABrbrKXIVoNmAlkACOvo8c9MYcmTZ7EpPVhWos9j3vPDx
	 B8XjqFm9vsGwdW8MxODsM3g8Hd4e9dn1weeANn2HXw9BvQkrv1sI9nFkHL7YWlX15mraA
	 hiNiYe4pwV9oLVWdup0XQ2jmJL64qvv+z3JLXnWWQWOko/UDVlCVuqmqj7dOpU0i37w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796018536;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=tlTUw0o3V9petdu18trztsK18DRWtt4JmQB34+FZjq0=;
	b=o4BDwD3GDmpTCmK3Jl5Xb6+G8TlMDqT9v34pCiZjJyaxMuzXfC7S1UtM6m45pOkNGK+E
	 R6av93CoxupTweEfSq7jrj4ho+TCWxV9pQdXGDZtTeVIOEhCbWzFkhUHJ32XKEx9ZBScZ
	 EWEgg3ve9TT8x1UC5w6GDVuOsPNU461cuwBkxZ44IAPf45e8+zkU3yD71Sz3gP2TtBp6q
	 4nVR4VDale/cP8XiS3pjzF1IribfYPz+lQs0bAD3YoIhcMkxw1VSKcGW4TDj7l314e8UH
	 2PV0f1VvfIV3bDYpVFaToed1a0QGxrgRuM2dKRwv9aEEl5BP2D0ldkChqrNIFHRrmVQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796018536;
	bh=tlTUw0o3V9petdu18trztsK18DRWtt4JmQB34+FZjq0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jpkpR6ShzIh6hd/yBK14ToIWIvnyAq1s1nly+EAxN3j9WrEGLVGNx3Z6YQT9ZLAFY
	 TT7Yl9PO9xfYXAKjgBahojLKYaTz0HLIV3+p4pt21d4MRRsk9eLxEx7PxQqigdCTwj
	 7oAGutQnDnpoyHe4TUHWBGtQVxDR1j+nsle1DsyS/D5bKuZnwTvmeRlbHnO4vYZCJf
	 c80WzfKEoBxZc/6OtNM9dcZOa9fucgU/Qd0mnssSWA1bL5xHWoy3L4eB3m9ZRAUqZp
	 eroZyzGvPOmHE/Sgtxf47juezyrmEPFaSABteyS2RERn68k+EOn2h4pqByXC0nu89j
	 te4aaIodQAydQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1A60A80B9D;
	Mon, 30 Nov 2026 06:02:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 56CEE49D
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 06:02:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3462D605F9
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 06:02:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AAajFgVQ5ZaY for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 06:02:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9899C605EF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=dJhM2NnZ
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9899C605EF
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 06:02:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BAF8560220;
 Mon, 30 Nov 2026 06:02:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48B231F0089F;
 Mon, 30 Nov 2026 06:02:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796018531;
 bh=tlTUw0o3V9petdu18trztsK18DRWtt4JmQB34+FZjq0=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=dJhM2NnZRZOt2od+fSW831WURdzizQqiQjjJuK5S0g/VwOqXaSRdKUTXsFgbZejuU
 kajGzohEWI8xw4tmvo+TM+lsbwtvmV9Ca2k8PjuSV25zluYhJkqPL++neIgcaMrFmx
 rlXfXxVjKRy0kTJCgbqKKTaDtO8+x38A+S2/U5CenJyld3ykpDU6ydnHe+fYwpEd4i
 jw6sGNn4Dh4SwH4JAnHGyw8ultkJe5XWusGYTpntZLn5Ur/XosI45ubvdfnGBfM0zj
 podRBnty9c6D0ziOqjs/32u/vOhArngw8em01q5MoUxkkm9880EdO0qUdAFyD6KkZO
 1xj0LZonDhe0A==
Subject: Re: [PATCH net] ice: fix XDP ring leaks on setup failures
From: netdev-bot+sashiko@kernel.org
To: lee@jaeyeong.cc
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, bpf@vger.kernel.org, 
 stable@vger.kernel.org
Date: Mon, 30 Nov 2026 06:02:09 +0000
Message-ID: <179601852983.3146.4821173856827528209@kernel.org>
In-Reply-To: <20261129055937.273668-1-lee@jaeyeong.cc>
References: <20261129055937.273668-1-lee@jaeyeong.cc>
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch is titled "ice: fix XDP ring leaks on setup failures"
  and blames 288ecf491b16, but one setup-failure path in…

--

ice: fix XDP ring leaks on setup failures

This patch changes the error unwind in ice_xdp_alloc_setup_rings(). If
the ring_stats allocation fails, the unpublished XDP ring is now freed
directly. The free_xdp_rings loop now unwinds every published ring,
including those whose descriptor allocation did not complete.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index 47c6798c97e8f..522492d58c507 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -2568,7 +2568,7 @@ static int ice_xdp_alloc_setup_rings(struct ice_vsi *vsi)
>  
>  free_xdp_rings:
>  	for (; i >= 0; i--) {
> -		if (vsi->xdp_rings[i] && vsi->xdp_rings[i]->desc) {
> +		if (vsi->xdp_rings[i]) {
>  			kfree_rcu(vsi->xdp_rings[i]->ring_stats, rcu);
>  			vsi->xdp_rings[i]->ring_stats = NULL;
>  			ice_free_tx_ring(vsi->xdp_rings[i]);

[Severity: High]
This fixes the two unwind cases inside ice_xdp_alloc_setup_rings(). Is
there still a setup failure in the caller, ice_prepare_xdp_rings(), that
leaks the same ring_stats allocation from 288ecf491b16?

When ice_xdp_alloc_setup_rings() succeeds, every vsi->xdp_rings[i] owns
a kzalloc'd ring_stats, a devm tx_buf array and a dmam descriptor ring.
When cfg_type is not ICE_XDP_CFG_PART, the caller then does:

drivers/net/ethernet/intel/ice/ice_main.c:ice_prepare_xdp_rings() {
    ...
	status = ice_cfg_vsi_lan(vsi->port_info, vsi->idx, vsi->tc_cfg.ena_tc,
				 max_txqs);
	if (status) {
		dev_err(dev, "Failed VSI LAN queue config for XDP, error: %d\n",
			status);
		goto unmap_xdp_rings;
	}
    ...
unmap_xdp_rings:
	ice_unmap_xdp_rings(vsi);
clear_xdp_rings:
	ice_for_each_xdp_txq(vsi, i)
		if (vsi->xdp_rings[i]) {
			kfree_rcu(vsi->xdp_rings[i], rcu);
			vsi->xdp_rings[i] = NULL;
		}
    ...
}

ice_unmap_xdp_rings() only restores the q_vector->tx.tx_ring pointers.
The clear_xdp_rings loop then frees only the ring struct.

ring->ring_stats is never freed on this path, and once the ring is gone
nothing points to it. ice_free_tx_ring() is never called either, so
tx_buf and desc stay on the devres list until the driver unbinds. Each
failed XDP attach or channel reconfiguration would add one more leak per
XDP Tx queue.

The normal teardown in ice_destroy_xdp_rings() calls ice_free_tx_ring(),
then kfree_rcu() on ring_stats, then kfree_rcu() on the ring. Could the
clear_xdp_rings label in ice_prepare_xdp_rings() do the same full
per-ring teardown instead?

That would cover the ice_cfg_vsi_lan() failure as well as both failure
points inside ice_xdp_alloc_setup_rings(). It would also make the
separate unwind in ice_xdp_alloc_setup_rings() unnecessary.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261129055937.273668-1-lee%40jaeyeong.cc
