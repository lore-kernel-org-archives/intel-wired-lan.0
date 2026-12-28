Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248FB606A682
	for <intel-wired-lan@archiver.kernel.org>; Mon, 28 Dec 2026 11:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=1K1iTWim;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYWa8xJK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E3F4080BB8;
	Mon, 28 Dec 2026 11:19:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BIuxbFf84nZV; Mon, 28 Dec 2026 11:19:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BB35080BB2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798456755;
	b=hd6rBBvseUqWHaIEHf0wbHPhMJPiG5CLgUWlP2dHBJhJ0YstGbDxSdlmYuPxjrWpit+A
	 PsYieJDpXSGhib4+vFdrfjhyMLceqrB1lRrXpL1dEej/VtRm8FCOZvStNd7nrpz93OW7U
	 EJGr2ym52cuhcSYmByb1iNVM0LfTDR2f+s4St4f5wJWQRnxNV0sJL4hLCAlSZY1Pvq3Ed
	 K8Uq57jWStrWOD3g+I6z71titVEfPqyB5PdBd30jkqYy9YQx3OSrXUce3+iGfPmlxE061
	 FyTqz2Tbc0lj8yDRbdU4pG52w4w+ZTuphMl0310GJs+q6ruD1Cum3koI1o8/AdgDd8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798456755;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=gxpfu8V6NCxBFJpRTNZtEEiEvewcV2a9d7jdGPRrYQ8=;
	b=G2N+7R8SlOnNalXauaSRjlp3zkKHNBVLINvW8ru01pWKPHmCWHYchCkAWNqCDSC0ZG/C
	 ebqmdFyZ0sDqz/92iHTFQR1QjKN5pVrktaQKqLi1kYds9NDiscUFx85PX77cnZArixwlx
	 xgSUKyr175b7nxAEJzhcX5QRrFTiH3BM6bOHQdaVKhoCwXvnqTmo0DaNeo7kZJFMj6pt8
	 h9Y+8yBJ40EejhrO531lTOVuxMvQZw+CfeWCSeGFckxkO/2ydDzJTcJxcFCpgvv/LNmU0
	 pYaiuCUaCEwmO6pChkR3FV3PzYf4JLFA18U+GuIJOYgi+aGDKOiyyqpYS6GXOr4qE1g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798456755;
	bh=gxpfu8V6NCxBFJpRTNZtEEiEvewcV2a9d7jdGPRrYQ8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1K1iTWim+ETquPk70l+7YlO20AGdDzmqQQE9EH6MvQAP1KBE3iWmkAgX4/QJIy8EI
	 4pPJOJKCtRc8OqIOdIgJR96xIJdaRnf2ZFABVxk7KR9PXGkRs24UceojANdk/o6I9S
	 oo+Qj3H+YShAP3ARYIybcjTsSm0Wo3tLHbtz/lreS5OyCt6TC/OWHInSl4kDu4aEVt
	 dh2v+KXpnRXfLs3Ishrs1Nd8TyNDHutCUnFlCkBJ9hxT2Tb/RViENVZvs3+Q7KZJXP
	 Ivyt7Liq37l+j+7F23GiOwM5Jk549qIg60/Qe32ELCkSKpB8wvPkEgqKfWJ1hJEZbx
	 zds7RAw4E+u6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB35080BB2;
	Mon, 28 Dec 2026 11:19:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2AC6C49E
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 11:19:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1C4F9400A9
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 11:19:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6AXHAmIrFi7q for <intel-wired-lan@lists.osuosl.org>;
 Mon, 28 Dec 2026 11:19:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org AC5FD4008D
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=VYWa8xJK
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AC5FD4008D
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 11:19:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2C051609E0;
 Mon, 28 Dec 2026 11:19:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAACD1F000DA;
 Mon, 28 Dec 2026 11:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798456750;
 bh=gxpfu8V6NCxBFJpRTNZtEEiEvewcV2a9d7jdGPRrYQ8=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=VYWa8xJKBOZMk0m5INsqUTG473GB95HvmxDjRCjxxby/LOEyBH1KXVld7XIdVZ0iM
 b/yA/pZvbRleHBMDea2/Sm4wtGos4/EdVP0q+6eb4H3+hq6EcBGjLTPJenZsATThSs
 gLKG0oivg3SMjlXJYDfBLyiI1VJ75tXnfyYO6u2Quof2DsFCfwfe8myEOIsZgYF+wR
 REGiKK1Csjh7Lwjml6tVRfB5eQ5ycCNGi17yTabABdN50g+lG+GsuUHjLp/sHHFMHf
 2r5bH4R0QquVxtX4oN4kk/yTOWjCNPusj8HF0pggtNzPl4iLt5o+tltj1nOW2uuoow
 WR2ViNU9zsUvw==
Subject: Re: [PATCH net] udp: gso: Fix checksums of tunneled GSO_PARTIAL
 packets
From: netdev-bot+sashiko@kernel.org
To: danishkhateeb03@gmail.com
Cc: willemb@google.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 gal@nvidia.com, alice.kernel@fastmail.im, alexanderduyck@fb.com,
 daniel.zahka@gmail.com, anthony.l.nguyen@intel.com, sonunix@gmail.com,
 kernel-team@meta.com, netdev@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, regressions@lists.linux.dev,
 stable@vger.kernel.org
Date: Mon, 28 Dec 2026 11:19:09 +0000
Message-ID: <179845674950.179043.11924261072270977344@kernel.org>
In-Reply-To: <20261224105826.501365-1-danishkhateeb03@gmail.com>
References: <20261224105826.501365-1-danishkhateeb03@gmail.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 (1) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] __udp_gso_segment() in net/ipv4/udp_offload.c now writes a one-
  segment uh->len together with a whole-skb uh->check for every GSO…
- [Medium] mpnic_tx_lso() in drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
  now computes the UDP length to remove from the checksum as skb->len…
- [Low] The commit message does not mention a known remaining failure.
- [Low] The patch is tagged Cc: stable, but the information needed for
  backports is only in the notes below '---' and will be lost when the…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  __skb_udp_tunnel_segment() in net/ipv4/udp_offload.c computes wrong…

--

udp: gso: Fix checksums of tunneled GSO_PARTIAL packets

This commit makes __udp_gso_segment() compute the UDP checksum of a
GSO_PARTIAL skb over the whole skb again, while uh->len stays at one
segment. It also changes mpnic_tx_lso() to remove the whole UDP length from
the checksum instead of udph->len.

Closes: https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/

> udp: gso: Fix checksums of tunneled GSO_PARTIAL packets

[Severity: Low]
This isn't a runtime bug, but could the commit message mention the case that
remains broken?

The notes below the --- line say that VXLAN packets segmented a second time
in software, after GSO_PARTIAL, have a wrong outer checksum with and without
this patch. That text is dropped when the patch is applied, so the git
history would suggest that all tunneled GSO_PARTIAL checksums are now
correct.

One sentence about the remaining case in __skb_udp_tunnel_segment() would be
enough.

> Cover the whole skb again, and keep only uh->len at one segment. mpnic
> relies on the changed checksum, so adjust it too.

[ ... ]

> Cc: stable@vger.kernel.org

[Severity: Low]
This isn't a runtime bug either, but could the backport information move into
the commit message, or into a comment on the Cc: stable line?

The notes say that the mpnic_tx_lso() change is needed only since
6617d7ba6ea8 ("eth: mpnic: UDP segmentation offload"), and that stable
kernels don't need it. This is also lost when the patch is applied.

A stable tree with the Fixes: commits but without 6617d7ba6ea8 doesn't have
the UDP branch that this hunk changes, so the patch won't apply cleanly
there. A tree that has 6617d7ba6ea8 needs both parts together.

> diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
> index c5b606e390901..b3ec16421b805 100644
> --- a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
> +++ b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
> @@ -255,26 +255,25 @@ mpnic_tx_lso(struct mpnic_ring *ring, struct sk_buff *skb, __le64 *meta,

[ ... ]

>  	shinfo = skb_shinfo(skb);
>  	l4hdr = skb_checksum_start(skb);
> +	payload_len = cpu_to_be16(skb->len - skb_checksum_start_offset(skb));

[ ... ]

>  		struct udphdr *udph = (struct udphdr *)l4hdr;
>  
>  		l4len = sizeof(*udph);
> -		csum_replace_by_diff(&udph->check, (__force __wsum)udph->len);
> +		csum_replace_by_diff(&udph->check, (__force __wsum)payload_len);

[Severity: Medium]
Can payload_len include Ethernet padding here?

mpnic_xmit_frame_ring() pads short frames before mpnic_tx_lso() runs:

	if (skb_put_padto(skb, MPNIC_MIN_FRAME_LEN))
		goto err_drop;

For a UDP GSO skb shorter than 60 bytes, skb->len then includes the padding,
but the checksum seed doesn't. The old code used udph->len, which matched the
seed and didn't depend on padding.

mpnic_features_check() rejects GSO skbs below MPNIC_MIN_FRAME_LEN, but it
only sees the original skb. validate_xmit_skb() doesn't repeat the feature
check for the skbs returned by __skb_gso_segment().

If skb_segment() splits a UDP GRO skb with a frag_list, the last output stays
GSO whenever its payload is larger than gso_size. For example, with two
8-byte datagrams left over on untagged IPv4:

	frame length:  14 + 20 + 8 + 16 = 58, padded to 60
	checksum seed: UDP length 8 + 16 = 24
	payload_len:   60 - 34 = 26

Would the hardware then start from a value that is off by 2, and send both
datagrams with a wrong UDP checksum?

Could the length be taken before padding, or could such short GSO skbs be
fully segmented before they reach the driver?

> diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
> index 8c77f6f95fb1a..5823a8f768f81 100644
> --- a/net/ipv4/udp_offload.c
> +++ b/net/ipv4/udp_offload.c

[ ... ]

> @@ -545,6 +547,14 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
>  						  ip_hdr(gso_skb)->daddr, 0);
>  	}
>  
> +	/* With GSO_PARTIAL, uh->len is the length of one segment, but the
> +	 * checksum covers the whole skb.
> +	 */
> +	if (skb_shinfo(gso_skb)->gso_type & SKB_GSO_PARTIAL)
> +		oldlen = htons(gso_skb->len);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but does
the outer UDP header need similar second-pass handling in
__skb_udp_tunnel_segment()?

On the first pass, a GSO_PARTIAL output skb gets a one-segment outer uh->len.
For encapsulated skbs with an outer checksum, the whole-length seed in
uh->check is then replaced with a finished checksum:

	uh->check = gso_make_checksum(skb, ~uh->check);

If that skb is segmented again with SKB_GSO_PARTIAL still set, the function
reads both fields back as if uh->check were still a pseudo-header seed:

	if (skb_shinfo(skb)->gso_type & SKB_GSO_PARTIAL)
		partial = (__force __wsum)uh->len;
	else
		partial = (__force __wsum)htonl(skb->len);
	partial = csum_sub(csum_unfold(uh->check), partial);

Wouldn't every output segment then get a wrong outer UDP checksum?

The common tunnel stackings don't seem to reach this, because vxlan and
geneve clear SKB_GSO_PARTIAL in udp_tunnel_handle_partial(). One path that
might is a UDP tunnel with outer checksum over IPsec crypto offload, on a
sequence number wrap:

validate_xmit_skb()              <- creates the GSO_PARTIAL skb
validate_xmit_xfrm()
  xmit_xfrm_check_overflow()     <- reports the wrap
  skb_gso_segment()              <- segments it again

This path comes from reading the code and was not tested. The notes report
the same symptom with and without this patch.

> +	else
> +		oldlen = udp_hdr(gso_skb)->len;
> +
>  	skb_pull(gso_skb, sizeof(*uh));
>  
>  	/* clear destructor to avoid skb_segment assigning it to tail */
> @@ -573,7 +583,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
>  
>  	/* compute checksum adjustment based on old length versus new */
>  	newlen = sizeof(*uh) + mss;
> -	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
> +	if (skb_is_gso(segs))
> +		mss *= skb_shinfo(segs)->gso_segs;
> +	check = csum16_add(csum16_sub(uh->check, oldlen),
> +			   htons(sizeof(*uh) + mss));

[Severity: High]
Can this produce skbs that a second pass through __udp_gso_segment() no
longer handles correctly?

The checksum is widened to the whole skb for any GSO output, while uh->len
stays at one segment. The oldlen code above recognises that format only when
SKB_GSO_PARTIAL is set. Two kinds of skb seem to have the format without the
flag.

The first is the frag_list split in skb_segment(), which is only taken
without NETIF_F_GSO_PARTIAL:

	if (!max_segs && !(features & NETIF_F_GSO_PARTIAL)) {

The outputs can still be GSO skbs, but the flag is added only if the feature
is present:

	type |= (features & NETIF_F_GSO_PARTIAL) / NETIF_F_GSO_PARTIAL * SKB_GSO_PARTIAL;

An example is UDP GRO forwarding (NETIF_F_GRO_UDP_FWD) out of a VLAN device
whose real device has SG and checksum offload, but neither NETIF_F_FRAGLIST
nor NETIF_F_GSO_UDP_L4. The VLAN device splits the skb, then the real device
needs software segmentation again.

With 17 segments of 1200 bytes per output skb:

	first pass:   uh->len = 1208, uh->check covers 20408
	second pass:  oldlen = 1208, so uh->check stays off by 19200

The second is nested UDP tunnels. A vxlan or geneve device with
tx-gso-partial enabled (off by default) partially segments an already
tunneled UDP GSO skb. The flag is then removed before the second header is
added:

vxlan_build_skb()
  udp_tunnel_handle_partial()
	if (double_encap)
		skb_shinfo(skb)->gso_type &= ~UDP_TUNNEL_STRIPPED_GSO_TYPES;

The inner UDP header keeps the one-segment uh->len and the whole-skb
checksum. If the NIC can't fully offload the result, the stack calls
__udp_gso_segment() again and oldlen comes from uh->len.

In both cases, wouldn't the segments go out with a wrong UDP checksum and be
dropped by the receiver? Before this patch, uh->len and uh->check of these
skbs both used one segment, so the second pass adjusted the checksum
correctly.

Could oldlen be derived from gso_skb->len for every skb whose checksum covers
the whole skb, or could uh->len and uh->check be kept consistent whenever
SKB_GSO_PARTIAL is not set? The nested tunnel case would need handling too,
because there the flag is removed after segmentation.

> @@ -601,9 +614,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
>  	/* Unless skb fits perfectly as GSO_PARTIAL, the trailing
>  	 * segment may not be full MSS, account for that in the checksum
>  	 */
> +	len = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
>  	if (!skb_is_gso(seg))
> -		newlen = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
> -	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
> +		newlen = len;
> +	check = csum16_add(csum16_sub(uh->check, oldlen), htons(len));

The last output skb gets the same mix of a one-segment uh->len and a
whole-skb checksum here when it is still a GSO skb, so the question above
applies to it as well.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224105826.501365-1-danishkhateeb03%40gmail.com
