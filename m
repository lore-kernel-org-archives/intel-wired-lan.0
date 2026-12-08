Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F36606A32D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 10:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CL6QKrLG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5pNYy/z
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 090A2405D1;
	Tue,  8 Dec 2026 10:22:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ckY42jgP_vJL; Tue,  8 Dec 2026 10:22:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2FA37405BD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796725331;
	b=LHVxLyrHZpBS8owoLyVNeZzp+kBsTB81ACjS2k3DFkJJIxlYtiPbMgNcMLWzJ8Y+locY
	 VhhlXe1tVhJtQjippMlxnJrmEwazknsg9285MSBsGA5JhhHmF1JlXGYmBt0vlxV1fsnZr
	 bgaX4z5hEZop4xGEZiLu0SVFTNM9Sx059iQb2DPiYXakzR7LGMY/HSKyz+g00V6dNe2I/
	 1Yuq9mQ/hJHB21BFQe68VoSn7XAk8oLiPksIbKUvakrqEtlqiGT25ex3CXSHYQDVmzRw6
	 n6mcaJKxbAB5EtK3m0SjorUuGHIa3MnSf1BiHK8HeyCpq4mgmRHNLfxrjPmAmrjzBwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796725331;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=h8XdQMZ9li86Mvc8ZNk74/jAOqWF3Ze1O2GOz6XWBWw=;
	b=ayvyHYlomutFcqZopPphR9cgjDBmRsxmBStt3pI81IM2CrihO/r2adRXZ5AhwkU98SwN
	 QoXlvxXduAIeZ28/GpUkSe9a2m51YW5kavMNdm2Q4VsfMaEhJTM/WKJt5ERstjoYwqohj
	 mWpmL+2oVk8gSA61KBZS8lx0pciqti8cunZbmsWNGIcpcMWctfB7xRwiS3tRg0vep1oAe
	 7xxZUpX1v31UHbAFP79jHgiqTUD5+KwwGj8H7MEQB6x2qixL+/cw8D/oTuQKA9gALz2mw
	 hfH80cr9sb6j6MhKvuJUzAGxH2NXVmZ8ygZdUIcQqWn7LfoTDl1SoLcR8LPeCOk8uMQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796725331;
	bh=h8XdQMZ9li86Mvc8ZNk74/jAOqWF3Ze1O2GOz6XWBWw=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=CL6QKrLGSVqIB5kCWjbRhDADUaOUaaeByBte+hgHymP4u/bLWOxcJg9Z38dbrwcFn
	 OzNgAeshByt3F7oCbQ3badb+VrcLPCAky2FJs038xtMcBfBcsfc68KbvyKjUgreWkF
	 k9FUoF/8ps7KjY9LZTwu/OAy8B/wXCqVlSEr+fFoN+t2j9HtVzr0k7ZAqc+lARcJk0
	 zVPOLQ6OW8gO+wY8lxKg+donmcIg+FBDlAkmAkPjKXhbOsWMclEscg2hRUTgRaCeb5
	 ojmqGsqV/fyLuhbsMTsLudINFRnQIkz4IJUqFEY/N24vPdaKl6ZKN7hv3SRY7X5bv5
	 Oz+3D8xdxpd9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2FA37405BD;
	Tue,  8 Dec 2026 10:22:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E127B2BD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 10:22:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D11CD80D36
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 10:22:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fOP9GkVn7r2j for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 10:22:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F212A80D02
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=M5pNYy/z
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F212A80D02
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 10:22:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AD4C161372;
 Tue,  8 Dec 2026 10:22:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4572D1F00936;
 Tue,  8 Dec 2026 10:22:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796725324;
 bh=h8XdQMZ9li86Mvc8ZNk74/jAOqWF3Ze1O2GOz6XWBWw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=M5pNYy/z/MDJUFAvCJmvQ7Zwrx6AXhJtGXsTqpNOpKk+wvkkQLOQflPyezqeVAPvh
 tFSKMShcsxvdqfeif8g/MLhfRY2QmFlzaq4CqMSggFHWvhir8zYIBrT59Jxf7zPtZl
 HNYR9c9ASiNVzEK3YJMszfa9a1WLedOTrfQ2JJhMpnr8FvPOrTW4B1Xza912B+Gxk6
 BsM2dgKlWKVfifJseLI0/Qn6qTbEyeYgDI/usFzWjnNKt5D6jZNvKz/WoUR12g4ofB
 o+bOlV6zP9IhlBf6gPqkpjbzzCXJC0Sxtnvx22X0FYkyhn7Ws74HGsyxDkDs9f9xug
 XGEduXl35LXIw==
Message-ID: <sashiko-outbox-256175@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 10/10] ice: fix unsigned stat widths
To: "Petr Oros" <poros@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
In-Reply-To: <20261207102028.1027184-11-poros@redhat.com>
References: <20261207102028.1027184-1-poros@redhat.com>
 <20261207102028.1027184-11-poros@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:22:03 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ice: unlocked u64 stat widening risks 32-bit tearing in ice_vsi
--

commit ee867f9ea5517ab18dfbc5cec33bb546230584b0
Author: Petr Oros <poros@redhat.com>

ice: fix unsigned stat widths

This commit widens tx_restart, tx_busy, rx_buf_failed, and rx_page_failed in
struct ice_vsi from u32 to u64 to prevent truncation of 64-bit per-ring
counter sums.

> diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/=
intel/ice/ice.h
> index 432da05c48c08..a14e290ef27af 100644
> --- a/drivers/net/ethernet/intel/ice/ice.h
> +++ b/drivers/net/ethernet/intel/ice/ice.h
> @@ -345,10 +345,10 @@ struct ice_vsi {
>  	u64 tx_linearize;
>  	DECLARE_BITMAP(state, ICE_VSI_STATE_NBITS);
>  	unsigned int current_netdev_flags;
> -	u32 tx_restart;
> -	u32 tx_busy;
> -	u32 rx_buf_failed;
> -	u32 rx_page_failed;
> +	u64 tx_restart;
> +	u64 tx_busy;
> +	u64 rx_buf_failed;
> +	u64 rx_page_failed;
>  	u16 num_q_vectors;
>  	/* tell if only dynamic irq allocation is allowed */
>  	bool irq_dyn_alloc;

[Severity: Low]
Can widening tx_restart, tx_busy, rx_buf_failed, and rx_page_failed to plain
u64 introduce 64-bit load/store tearing on 32-bit architectures?

CONFIG_ICE does not depend on 64BIT.  Because ICE_VSI_STAT() computes the
field size with sizeof_field(), __ice_get_ethtool_stats() now reads these
counters with plain *(u64 *)p loads while ice_update_vsi_ring_stats() writes
them with plain stores without locking or u64_stats_sync:

CPU0                                CPU1
ice_get_stats64()                   __ice_get_ethtool_stats()
  ice_update_vsi_ring_stats()
    vsi->tx_restart =3D ...             *(u64 *)p  <-- torn 64-bit load

On 32-bit systems, a concurrent update during a 2^32 rollover tears across
the two 32-bit halves and returns a transient bogus ethtool -S value.  Using
atomic64_t or synchronizing updates and reads would prevent tearing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207102028.1027=
184-1-poros@redhat.com?part=3D10
