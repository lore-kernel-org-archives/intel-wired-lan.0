Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88375606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 00:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9oyLgA7M;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJDUmk3J
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5E11960681;
	Wed, 30 Dec 2026 00:55:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xpj_W1AHuLHL; Wed, 30 Dec 2026 00:55:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4392D60689
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798592114;
	b=KJppbw6m5kvhkFqypzMPe7Pq6y0v70KWINKzCpQCX7RiPDFrzQhoGlb0p+dMjLAhds01
	 j3elZ/GLVG1ZX6k5zamrZ3hD3DlNPOXLrEufP/Y/NPYatkZyn+rWG/qOO0BZcteFNtyhu
	 B0MiBMhijF2OAhgl04ZtibOt3lvoaumgz0ViPQEnwsWerEo28bXo/vOjoYIJ6D6kgbD5s
	 A0kjCIH37apiIewbwHoPTmQcsow6VUStKD5pgBVuHOTFB+ZbS3SzufPXwV33Fqoh4AeMV
	 Y+2fHZv9GqpHrKZtsPH55k8Ev2ehpgL41gT5s+ZH8rP1obDotwtLTftNphZyndyihrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798592114;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ti5QAJxGsCGfYjlFfB9R5dvMe4G2o277fLIpUES00C0=;
	b=aFNBtm0jnaVOT3bb+FDYOfE6l2ybY6vz9S8UszTXXm2VBv1igkzZrExTjT04uDsKptoe
	 FEnyd1VLYrw85aXwQVIRWCppjUUlEZyYa9Z6AXjoeQk78RJ/K4jLpTsshiugXvleXo8Re
	 tgF5HMwM8QEblTm6Z+VZil502EC9nCPd/lPde6cZUwbpFPCAAVyTivxAy8HMKF3TPFusC
	 Vm2w7PHoubhrn09DFHQkC1bzEoMHAs6umBPKCXyroWllfW1VQCMCb6G/y++XAkNHTgvdj
	 mPOQW6m39MlkmK31vVG/ouE888q1c9bO8gy8pBwNyKMl0gkLolTwXhbLNu7HUOTAm7Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJDUmk3J;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798592114;
	bh=ti5QAJxGsCGfYjlFfB9R5dvMe4G2o277fLIpUES00C0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=9oyLgA7MNAEAQ81qwmJWZDkCxxHifoIOtBYwIce7oY2mEos2BYL8erWc/fMKPzJun
	 LwhfP+xHQ/Zmc32Fd9p+/g8+zsH0/cvecl0WB8o1J+aHnScA2luErp+qu4T3MLBpzy
	 SB/d6ladzj+ma8aZHVztAl/IKihq7yJW3JT3nzFmRI0LHtrh7gZwazlJye3Ompw9ve
	 y/t05fxZsUnK95A3JFH8o6zzEIkf+BPJU/+rUSQxOjEHvBZEl+jJCAJHxR96Kmt8hb
	 t67YG7Bzk28QvlPGCU27N/0UriPNONACxveKdz2x0NSqtwmI7UR2+DEBjDn/qCV+pG
	 sPIVsVLvrwCDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4392D60689;
	Wed, 30 Dec 2026 00:55:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 084E2760
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 00:55:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EDE7D60681
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 00:55:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ao6OzJaRUZP2 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 00:55:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A8E686067D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=AJDUmk3J
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A8E686067D
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 00:55:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 363BE60101;
 Wed, 30 Dec 2026 00:55:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE8511F000D9;
 Wed, 30 Dec 2026 00:55:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798592109;
 bh=ti5QAJxGsCGfYjlFfB9R5dvMe4G2o277fLIpUES00C0=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=AJDUmk3JdT5rYbJDFbGO6/IlpbOa7dhwkC93sw1DGvO4+uOU1Fk68FMtJVkG39Wp7
 Z+q5KGoB+mPuN8ElCHPUZkE+xjOkNX+WQZ4wOGPA1vmBaAM+ubx4YN9RMCZ9RS77eQ
 URV4kTIsOQGmzFbg/sjAhAF4Xop4w5UPchCbykZO4/Iy2zVKiYMXiGqag4LWHvZBk0
 MY01Hy5hMcsbPKSGzX1dHSTLq1cgHVkXBt5s/kQYQ+0hO115cZjEn3TjIkBDcKujyy
 UpK+7xXa+VZvJDngIlE0KwRA4GO7kbUyHqRuLfAffE+ZN+j1L7JrptPT5456ilCg8l
 7bTMtVZsJ46Bw==
Subject: Re: [PATCH net v3] udp: gso: Fix checksums of tunneled GSO_PARTIAL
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
Date: Wed, 30 Dec 2026 00:55:08 +0000
Message-ID: <179859210843.2435140.11847738400182351066@kernel.org>
In-Reply-To: <20261227035219.91079-1-danishkhateeb03@gmail.com>
References: <20261227035219.91079-1-danishkhateeb03@gmail.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] Tunneled GSO_PARTIAL packets can still leave with a wrong outer
  UDP checksum when __skb_udp_tunnel_segment() segments its own…
- [Medium] The changelog claims more for nested tunnels than the reported
  testing supports.
- [Medium] udp: u16 newlen truncates >=64K length in __udp_gso_segment()

--

udp: gso: Fix checksums of tunneled GSO_PARTIAL packets

This commit makes the checksum of a UDP GSO_PARTIAL skb cover the whole skb
again and uses skb->len as the old length in __udp_gso_segment(). uh->len is
set to the length of one segment only for GSO_PARTIAL skbs, and mpnic is
adjusted to match the changed checksum.

Closes: https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/

> Cover the whole skb again, and use skb->len for the old length, since
> uh->len can be the length of one segment. This also fixes nested
> tunnels.

[ ... ]

> Cc: stable@vger.kernel.org # 7.3.x and older: 335a0378a755: net: gso: clear the GSO state of the last output segment
> Tested-by: Phan Son <sonunix@gmail.com> # ixgbe X520, port to 7.0.14

[Severity: Medium]
Is "This also fixes nested tunnels" accurate for all the kernels covered by
the stable tag?

The notes below the --- line say this about the 7.0.14 test setup:

    VXLAN in VXLAN over veth still drops as many as without the patch
    there.

No cause is given for that result. The nested GSO_PARTIAL path already
exists in v7.0, where vxlan_build_skb() calls udp_tunnel_handle_partial(),
so a missing feature doesn't seem to explain it.

The notes are dropped when the patch is applied. The git history would then
have the unqualified nested tunnel claim, 335a0378a755 as the only
prerequisite for 7.3.x and older, and a Tested-by for the 7.0.14 port where
the nested test still dropped packets.

Could the cause of the 7.0.14 result be found, and any further prerequisite
be listed in the stable tag? Otherwise, could the nested tunnel claim and the
scope of the Tested-by be limited to what was shown to work?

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

[Severity: High]
This corrects the old length for the inner header when a GSO_PARTIAL skb is
segmented again. Can the outer UDP checksum still be wrong in that case?

With SKB_GSO_UDP_TUNNEL_CSUM set and the inner checksum offloaded, the first
pass writes a one-segment uh->len and a finished outer checksum:

net/ipv4/udp_offload.c:__skb_udp_tunnel_segment() {
    ...
	if (gso_partial && skb_is_gso(skb)) {
		udp_set_len_short(uh, skb_shinfo(skb)->gso_size +
				  SKB_GSO_CB(skb)->data_offset +
				  skb->head - (unsigned char *)uh);
    ...
	if (skb->encapsulation || !offload_csum) {
		uh->check = gso_make_checksum(skb, ~uh->check);
    ...
}

If that skb is then segmented in software, the second pass does:

	if (skb_shinfo(skb)->gso_type & SKB_GSO_PARTIAL)
		partial = (__force __wsum)uh->len;
	else
		partial = (__force __wsum)htonl(skb->len);
	partial = csum_sub(csum_unfold(uh->check), partial);

This treats uh->check as a pseudo-header seed that contains uh->len. At this
point it is a finished checksum that was built from the full length, so
wouldn't every resulting segment get a wrong outer checksum?

The notes say this happens with and without the patch, and was only seen with
a test driver. From reading the code, bnxt VF representors look like an
in-tree way to get there:

bnxt_vf_rep_netdev_init()
    dev->gso_partial_features = pf_dev->gso_partial_features;

The representor has no ndo_features_check, so GSO_PARTIAL segmentation is
done there first. The result is then passed on to the PF:

bnxt_vf_rep_xmit()
    dev_queue_xmit(skb)
        bnxt_features_check()
            bnxt_udp_tunl_check()

If the UDP port of the tunnel is not one the PF offloads,
bnxt_udp_tunl_check() returns false and bnxt_features_check() does:

	return features & ~(NETIF_F_CSUM_MASK | NETIF_F_GSO_MASK);

The skb is then segmented in software with SKB_GSO_PARTIAL still set. Inner
TCP can take this path too. Inner UDP GSO also needs BNXT_FLAG_UDP_GSO_CAP.

Using skb->len in __skb_udp_tunnel_segment() would not be enough on its own,
since a finished checksum also has to be told apart from a seed.

Could the tunnel handler be fixed as well, or could the changelog mention
this remaining case, given that the subject is "Fix checksums of tunneled
GSO_PARTIAL packets"?

[ ... ]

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
> +	check = ~csum_fold(csum_add(partial, (__force __wsum)htonl(len)));
>  
>  	for (;;) {
>  		if (copy_dtor) {

[Severity: Medium]
Can this assignment truncate the UDP length? newlen is still a u16, while
len is now an unsigned int and check is computed from the full 32-bit
htonl(len).

For a GSO segment without SKB_GSO_PARTIAL and with a UDP length of
68008, newlen becomes 2472. udp_set_len_short() writes that to uh->len,
and its DEBUG_NET_WARN_ON_ONCE(len >= GRO_LEGACY_MAX_SIZE) can't fire
because the value was already cut to 16 bits. The trailing segment after
the loop has the same problem.

udp_set_len() would store 0 for such a length, so that udp_get_len() can
recover the real one from the skb. With 2472 in the header, udp_rcv(),
udpv6_rcv() and udp_validate_len() in conntrack see a length that
matches neither the skb nor the checksum, and can truncate or drop the
packet.

The notes say that such packets only come from a test module, since
sendmsg() and GRO stop at 64K for UDP. From reading the code, virtio_net
looks like an in-tree source:

receive_mergeable()
    virtnet_skb_append_frag()
        nskb = alloc_skb(0, GFP_ATOMIC);

Once MAX_SKB_FRAGS is reached, nskb is chained on the frag_list of the
head skb. __virtio_net_hdr_to_skb() only limits the payload to
gso_size * UDP_MAX_SEGMENTS, so 136000 bytes with a gso_size of 4000 are
accepted.

If that skb is forwarded to a macvlan or ipvlan device without
NETIF_F_FRAGLIST and with gso_max_size raised above 64K, skb_segment()
can split it at the frag_list into two GSO skbs with 68000 bytes of
payload each, both without SKB_GSO_PARTIAL. Is there something that
prevents this?

There is also a related case with an untrusted gso_size between 65528
and 65534, which __virtio_net_hdr_to_skb() accepts too. There
sizeof(*uh) + mss wraps to 0..6 in newlen. That truncation is older than
this patch, but the checksum now uses the untruncated length, so the two
no longer agree.

Would it work to make newlen an unsigned int and use udp_set_len() for
both writes of uh->len, or is there a reason to keep
udp_set_len_short() here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227035219.91079-1-danishkhateeb03%40gmail.com
