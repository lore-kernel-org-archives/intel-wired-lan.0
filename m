Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A241606A685
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 03:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=v8b3ycnC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i41ft7kT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 33B234043A;
	Wed, 30 Dec 2026 03:42:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gy4J2gICvOx5; Wed, 30 Dec 2026 03:42:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 208CD404A1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798602167;
	b=iUS6Otvg8PJYRujk0DEs3j4fa3idTx6/BiUd4xFOvb/JJ0+nBEnYQgNRJFoOJ5b8PyiJ
	 S2AjwOa6GkSHNh1jRh4DoBSsk+0ou3I2oufZ/V5QO9XyDEgHizeq/TaxZRuh/R6yStxS7
	 hLddgEtceKoKAGoQJKPZxB8r6/IkgujuZI83tOAKlalGcww3cQhZ4fIkgUpEbsOVtl2jp
	 lAOrJy6S1jCA3nx0Vk2dFovmxsJvbJyeHu7q9ifGpoEnIfu85taAaN99LDoBc+IGpvY0O
	 HCoKhrX0mgcuQfhYxefL5qiF1IjuiYjwHTFrbFq+RdZXYI3g/FjR79E6fQtqK8ttrfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798602167;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xIuQS2MbCGXflAjMMRfyFXm1YIN9RZSTrzy9uNN4Y68=;
	b=m6X91saqmep64NJ2RwUBH0VALdj7I12Ke9hEFooU+prtVeCDgrtMz/NCrEefdhVlisXt
	 Rygpgv6ZmQ7SF0tItfcBOkzLCudoSgYKAC4NTkEUCAQZVfRLOUSbKYdaZcp75bkSBwiPF
	 omvt6U1Q/lwqW/wD1cR2wbys7aBYfOlwPKa/q+up9FD3pLH9vvZBf/Px+Ag96VwptJUF4
	 6aC0AKeAKeHu8ZXRE18/cDtx5RwfxOTvliEtaxXxDaZIqWVmyMFTSbM+CpjbwBgQNthvW
	 4c094EE4dnHvoIZHtMCh2qR2rASoUv464hT6PdrS6zrjoaVSJnke2bn5bq7ZjwFGrcw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798602167;
	bh=xIuQS2MbCGXflAjMMRfyFXm1YIN9RZSTrzy9uNN4Y68=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=v8b3ycnC9Ziz7BCNtINONxjDgabTZf8ejluEI7UEngpIezEvKBbka0Db65kKsjJey
	 qawGuQg26MJnvVXSW8NYomddPNjAZWS7kyHaWWOh7eaKPsvpojv9TEQhU5wxj97lRr
	 xAA/snz6k1rD5w7LqVTXbCibLAsgnjLTUNid48DcstLYZn7PahE734T/PxC44UxJkn
	 Ji5beDZ06t7Oo8+Yj3pVQlTS9LTS4PzkdmU8hfZfvx3+jO/5ks0VJ8YuUxeMtl2wuN
	 mkeyW4aNi3iHdb+yHqyT8wwCKVvT9fLHQH2XtVbC0DWMGtoGRsRW+IP9vafjYQftex
	 zFK7lfH/bU8SQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 208CD404A1;
	Wed, 30 Dec 2026 03:42:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8FD44760
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 03:42:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 75E6F80799
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 03:42:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m5bT_XCUi9_G for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 03:42:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5BBDD806C0
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=i41ft7kT
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5BBDD806C0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 03:42:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E648B417E8;
 Wed, 30 Dec 2026 03:42:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC2DA1F000DB;
 Wed, 30 Dec 2026 03:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798602163;
 bh=xIuQS2MbCGXflAjMMRfyFXm1YIN9RZSTrzy9uNN4Y68=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=i41ft7kTq7nS5+jISWXfUpJUvcmHky59x3VxrLQ+mrCWfL00P5OvrqIZqFNYUJ7Aa
 gs6vbPL4Uu0KxI1BkrYmfbaffAuoeYGhfFqIzFrcnxh7/XAe6N90a5ExC9o5Wmu/Wx
 8MeDkd3y50AwU4YfkDSUrfVt/5h/WtAYE18Afy+JS7EUVDmqyazDtui97onJY/pIZ3
 JIbQPOiBIkCwOWbr5SuHdo7Jy3A4sa2fQwpK1K8K9vGa1cKDtZJlQ0z6JdGeqTWDBm
 rueJs+P4Pd4mdVUJcY8Pak57TJtsc+ij8Rv5IUn34Zo5NaaZ95KmtnEzMwArZbfSOK
 nZhQqwi9S6cOA==
Subject: Re: [PATCH net v2] udp: gso: Fix checksums of tunneled GSO_PARTIAL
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
Date: Wed, 30 Dec 2026 03:42:42 +0000
Message-ID: <179860216244.2435140.9791820808404960681@kernel.org>
In-Reply-To: <20261226032603.36997-1-danishkhateeb03@gmail.com>
References: <20261226032603.36997-1-danishkhateeb03@gmail.com>
X-sashiko-severity: Medium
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The patch is tagged Cc: stable but silently depends on
  335a0378a755 ("net: gso: clear the GSO state of the last output…
- [Low] In __udp_gso_segment() (net/ipv4/udp_offload.c:586-587 and
  617-618), the patch assigns the 32-bit aggregate length `len` to the…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  __skb_udp_tunnel_segment() (net/ipv4/udp_offload.c:200-204 and…

--

udp: gso: Fix checksums of tunneled GSO_PARTIAL packets

This commit makes the UDP checksum of a GSO_PARTIAL skb cover the whole skb
again instead of a single segment, and uses skb->len rather than uh->len as
the old length. Only GSO_PARTIAL outputs keep a one-segment uh->len, other GSO
outputs go back to the full length. The mpnic driver is adjusted to match.

Closes: https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/

> diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
> index 8c77f6f95fb1a..efd69bf2836a7 100644
> --- a/net/ipv4/udp_offload.c
> +++ b/net/ipv4/udp_offload.c

[ ... ]

> @@ -545,6 +546,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
>  						  ip_hdr(gso_skb)->daddr, 0);
>  	}
>  
> +	/* The checksum covers the whole skb, but after GSO_PARTIAL, uh->len is
> +	 * the length of one segment.
> +	 */
> +	partial = csum_sub(csum_unfold(udp_hdr(gso_skb)->check),
> +			   (__force __wsum)htonl(gso_skb->len));
> +

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
__skb_udp_tunnel_segment() in net/ipv4/udp_offload.c still produce a wrong
outer UDP checksum when a tunnel skb that already went through GSO_PARTIAL is
segmented again in software?

With SKB_GSO_UDP_TUNNEL_CSUM set, the first pass writes a one-segment uh->len
and stores a finished checksum:

	if (gso_partial && skb_is_gso(skb)) {
		udp_set_len_short(uh, skb_shinfo(skb)->gso_size +
				  SKB_GSO_CB(skb)->data_offset +
				  skb->head - (unsigned char *)uh);
	...
	if (skb->encapsulation || !offload_csum) {
		uh->check = gso_make_checksum(skb, ~uh->check);

The second pass then treats that finished checksum as a pseudo-header sum
covering uh->len:

	if (skb_shinfo(skb)->gso_type & SKB_GSO_PARTIAL)
		partial = (__force __wsum)uh->len;
	else
		partial = (__force __wsum)htonl(skb->len);
	partial = csum_sub(csum_unfold(uh->check), partial);

and gso_make_checksum() folds it in again. Using skb->len there, as this hunk
does in __udp_gso_segment(), would not be enough, since the stored value is no
longer a pseudo-header sum.

>From reading the code, one possible path is bnxt_vf_rep_xmit() in
drivers/net/ethernet/broadcom/bnxt/bnxt_vfr.c. The representor copies
gso_partial_features from the PF but not its segment limit, and passes the skb
on without clearing the tunnel GSO flags:

bnxt_vf_rep_xmit()
  dev_queue_xmit()        (PF limited to 64 segments when
                           BNXT_FLAG_UDP_GSO_CAP is absent)
    software GSO
      __skb_udp_tunnel_segment()

This path has not been run.

The notes below the --- line say that this outer checksum is still wrong with
and without the patch, but the changelog doesn't mention it. Could the
limitation be described in the changelog, given the subject "Fix checksums of
tunneled GSO_PARTIAL packets"?

>  	skb_pull(gso_skb, sizeof(*uh));
>  
>  	/* clear destructor to avoid skb_segment assigning it to tail */
> @@ -573,7 +580,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
>  
>  	/* compute checksum adjustment based on old length versus new */
>  	newlen = sizeof(*uh) + mss;
> -	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
> +	if (skb_is_gso(segs))
> +		mss *= skb_shinfo(segs)->gso_segs;
> +	len = sizeof(*uh) + mss;
> +	if (!(skb_shinfo(segs)->gso_type & SKB_GSO_PARTIAL))
> +		newlen = len;

[Severity: Low]
Should newlen in __udp_gso_segment() (net/ipv4/udp_offload.c) be an unsigned
int now that the 32-bit len is assigned to it, both here and for the trailing
segment after the loop?

newlen is still a u16, so a GSO output without SKB_GSO_PARTIAL and with a UDP
length of 65536 or more would have its length truncated. For example, 66008
would become 472.

The truncation also happens before the range check in udp_set_len_short(), so
the warning could not fire:

	DEBUG_NET_WARN_ON_ONCE(len >= GRO_LEGACY_MAX_SIZE);
	uh->len = htons(len);

udp_set_len() encodes such oversized lengths as 0 instead.

This would need a UDP_L4 GSO skb over 64K with a frag_list that is split into
outputs of 64K or more. No in-tree path that builds one was found, so this is
a consistency question rather than a demonstrated failure.

> +	check = ~csum_fold(csum_add(partial, (__force __wsum)htonl(len)));
>  
>  	for (;;) {
>  		if (copy_dtor) {
> @@ -601,9 +613,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
>  	/* Unless skb fits perfectly as GSO_PARTIAL, the trailing
>  	 * segment may not be full MSS, account for that in the checksum
>  	 */
> -	if (!skb_is_gso(seg))
> -		newlen = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
> -	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
> +	len = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
> +	if (!(skb_shinfo(seg)->gso_type & SKB_GSO_PARTIAL))
> +		newlen = len;

[Severity: Medium]
Does this check in __udp_gso_segment() (net/ipv4/udp_offload.c) depend on
335a0378a755 ("net: gso: clear the GSO state of the last output segment")?

The patch is tagged for stable, but that commit isn't listed as a
prerequisite, and it has neither a Fixes nor a stable tag itself.

In this tree, skb_segment() in net/core/skbuff.c clears gso_type on a tail of
one MSS or less:

	if (tail->len - doffset <= gso_size)
		skb_gso_reset(tail);

Before 335a0378a755 it only cleared gso_size:

	if (tail->len - doffset <= gso_size)
		skb_shinfo(tail)->gso_size = 0;

On such a tree SKB_GSO_PARTIAL stays set in the gso_type of the tail. The old
skb_is_gso(seg) test handled that case, but with the new test newlen would
keep the one-segment value of 8 + gso_size.

For example, with gso_size 1200 and 3 * 1200 + 500 bytes of payload, wouldn't
the 508 byte tail datagram be sent with uh->len = 1208 and be dropped by the
receiver as truncated?

Would it make sense to test both conditions:

	if (!skb_is_gso(seg) ||
	    !(skb_shinfo(seg)->gso_type & SKB_GSO_PARTIAL))
		newlen = len;

or to list 335a0378a755 as a stable prerequisite? The stable trees themselves
were not checked for this.

> +	check = ~csum_fold(csum_add(partial, (__force __wsum)htonl(len)));
>  
>  	udp_set_len_short(uh, newlen);
>  	uh->check = check;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226032603.36997-1-danishkhateeb03%40gmail.com
