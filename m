Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656A4606A32E
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 14:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=EHmX2WzP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEwIv5CY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 42E2B81FA2;
	Thu, 17 Dec 2026 14:21:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xQvaCc75xvKa; Thu, 17 Dec 2026 14:21:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 68FF781FA3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797517269;
	b=gm9rXCRPMckXF/4fBEddvogy+yXP2E2Mxus7qIH0+mub3BgVjnwgitmc8qByK02bfuTY
	 yDTK1bAgbhg0/JWyzHhPNJHT07Ix6OkX3fvkqk5kHsi+YFGYe0YmlAbWi2hswr3Rd+9jr
	 SizsmTRdKAauZQnR01ntBzUnQUXH79SZla6BlL/4SSQ1Z8cV9y1WURNjHc3DBNXttoYXZ
	 Ic4IIKCT5xFv+hV72cJ3ISVFV9Fy0NaUJKrUH28kLoSTlTQjaIKTxX5XzqmrZBm88wijs
	 wp4bkvAULsCG8PY5rUqpS641JpfzqXSNhVvyIUKCR//OZW4i8T4ey6ta2qpfX2LaxKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797517269;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jpIF0gtcZ35qk5wT8ClG7YYFmD+xI1kUktvdn17YBCY=;
	b=esR0XEvimZh6to6S8KrOle/o/mWjX2FmvqKNWYV43g5RDIeYc77Dv21l7sGll5NRhbIJ
	 QPA7UQ56IOO2D4eI84j8G8TY8t06GS9WyepelFW1cj7ufvwaz8hT8FQHrxzQBiFSmyQc5
	 fJAzLNQb+D5JwIeXEfVUtgGJ7ELPKSvBflV96oFAbiNVfMYRvmqB71g+KDPUBySCiwLlr
	 jMpAEdzj7Gio+Hf4MtXG9L6VoT1co/rasXnmk10hIOvaMH3xQEqCWr84Xg11Ei04tOetr
	 +ef/KeAsi6IGIMHIi11+4jREiJoZgN42533kZh391r3cv58Qdxi2VX/tKqbhbjQwXmg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEwIv5CY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797517269;
	bh=jpIF0gtcZ35qk5wT8ClG7YYFmD+xI1kUktvdn17YBCY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EHmX2WzPi/tb7nNPZFNM9qtERW4Zfw0CQ2yxoryVia+C3BVIdfZcjUQEGjiuxX/vU
	 h+jZMzHkLMHAnApSLePL9Wh3aDXcL+fexIoQ4lg2sgvFR2c2feYarwUlKHjZvBwLA6
	 d1sZ3bNoQtXCzIOMvyfsrwr2TE4LeegPDncKNeJh+2KHAiS3q7XhDtZdnbVrL8Muqs
	 WuCTLdFyPPcpsz/Fhjnembnm6pAyX+qiDUAsfBvGVq8BW3jSpKf+LYcvcEq1XiktOm
	 1XPfpv1pyDBSG4cCkZ8jYiH4Yk1T7vASP4Ea8V5WscIx5lJYSwYjehvAWBcyLNqXQV
	 X5UG0Nj8HMqqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 68FF781FA3;
	Thu, 17 Dec 2026 14:21:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CE76875E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:21:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BFE4581FA2
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:21:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HNFEP1yA3Qfz for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 14:21:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A46BC81FA3
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=leon@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=QEwIv5CY
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A46BC81FA3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:21:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E0E49625E2;
 Thu, 17 Dec 2026 14:21:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3B811F01564;
 Thu, 17 Dec 2026 14:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797517264;
 bh=jpIF0gtcZ35qk5wT8ClG7YYFmD+xI1kUktvdn17YBCY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=QEwIv5CYdRDSO8gITBLPjMrHBLVCQ6wQIAyV0v5MHjnTxEXEjz9ukLNx/orxXZfh3
 kCoRzxaTdlmJ/wdKskG//8xBx32cHYjUhR4szdU3tg99pW8CUW83rkBZjktPuJKTBl
 01+HcWc6RLanRvnL/F7WiOQ4qMQJ3X8pqQSPnLgWu+HHig1nc4ffPj/iizlH+5mKrt
 gU5pt/SdNk3k4R5eyJyAHSy0b4VK5qOmGu4iQNZoWNiAvSzagAlsTdY42W7Li+n7c2
 i8XljECoSbX+UI0J8F+6cPGEmGj7ed/yvql+THSp/KgFyNvlo8vvKpfkHDMc+7x2Ao
 pwvE5OPQBH2gA==
Date: Thu, 17 Dec 2026 16:21:00 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Jacob Moroni <jmoroni@google.com>
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, jgg@ziepe.ca,
 tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com,
 jay.bhat@intel.com, joshua.a.hay@intel.com, madhu.chittim@intel.com,
 brianvv@google.com
Subject: Re: [PATCH iwl-net v3 0/3] idpf, RDMA/irdma: Wait for device reset
 before releasing memory
Message-ID: <20261217142100.GZ32164@unreal>
References: <20261214234204.3449583-1-jmoroni@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214234204.3449583-1-jmoroni@google.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:42:01PM +0000, Jacob Moroni wrote:
> When irdma requests a function reset (for example, after a CQP
> timeout), idpf removes the RDMA aux devices before it triggers the
> HW reset. irdma rejects all CQP commands once a reset is pending,
> so the destroy calls made during device removal either fail, which
> leaks pinned pages, or free memory that the hardware may still be
> using.
> 
> Patch 1 changes idpf to trigger the reset and wait for it to
> complete before the core is deinitialized, and adds an AFTER_RESET
> event to notify irdma once the hardware has been reset. It also
> adds a WARN_REMOVE event that is sent during remove/shutdown so
> that irdma does not wait for an event that can never come.
> 
> Patches 2 and 3 use the events in irdma:
>  - Patch 2 waits for AFTER_RESET when a destroy command fails
>    because of a reset so that memory is only released after the
>    hardware has stopped.
>  - Patch 3 does the same when a dma-buf revoke fails.
> 
> Patches 2 and 3 depend on the events added in patch 1, so I think it
> makes sense for the whole series to go through iwl-net, but please
> let me know if another approach is preferred.
> 
> The wait only applies to idpf. ice and i40e do not send the events
> and are unchanged by this series. They will be addressed
> separately.
> 
> The series relies on "idpf: wait for the reset completed state in
> idpf_check_reset_complete()", which is in dev-queue. Without it,
> idpf_check_reset_complete() can return while the function still
> reads as active, and AFTER_RESET would be sent before the reset has
> taken effect.
> 
> These issues were hit in production when an unrelated device error
> caused a CQP timeout, which then caused irdma to request a reset,
> resulting in the IB device being deregistered while in use. This
> resulted in the IB core warnings being triggered. After digging
> into it (manually), the potential DMA-after-unpin scenario was
> proven with a focused test (all on GEN3 HW).
> 
> Tested on an idpf VF (GEN3 HW) with resets requested through a
> debug hook that simulates a CQP timeout, with the whole series
> applied. The details are in each patch.
> 
> Changes in v3:
>  - Call idpf_ptp_release() before triggering the reset so PTP MMIO
>    accesses and the PTP aux worker do not keep running across reset or
>    after a reset timeout (Sashiko).
>  - Document the device_lock() trade-off for a manual unbind of irdma
>    during a reset in the commit messages of patches 1 and 2, and the
>    dependency on "idpf: wait for the reset completed state in
>    idpf_check_reset_complete()" in patch 1.
>  - Rebased onto the current dev-queue.
> 
> Changes in v2:
>  - idpf sends WARN_REMOVE from idpf_remove() and idpf_shutdown(),
>    and irdma stops waiting when it arrives. This removes a 30 second
>    stall during idpf removal (Sashiko).
>  - ig3rdma_core_remove() only cancels the wait if idpf has not
>    started a reset. If irdma is unbound or unloaded during a reset,
>    the removal now waits for the timeout instead of releasing memory
>    while the hardware may still be running (Sashiko).
>  - Rebased onto the current dev-queue.
> 
> v2: https://lore.kernel.org/r/20261212022755.747945-1-jmoroni@google.com
> v1: https://lore.kernel.org/r/20261209030522.1257086-1-jmoroni@google.com
> 
> Jacob Moroni (3):
>   idpf: reset the device before removing the RDMA aux devices
>   RDMA/irdma: Wait for reset completion before releasing memory
>   RDMA/irdma: Wait for the reset when a dma-buf revoke fails

Please don't target RDMA patches or series at mailing lists outside the RDMA
lists. CC them or add them to the To line instead.

Thanks
