Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96A6606A31D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 15:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ymkoM/lu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSeZa/ep
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89B1D606DA;
	Sat, 12 Dec 2026 15:11:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7Vkntv0aQ0qn; Sat, 12 Dec 2026 15:11:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 68615606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797088306;
	b=A0SuXreRgqdtwrhU5rB2yQSJXJAErbOhctJkKnvxa/4MKMU9zGZAvSvpOVqMNUea0SuC
	 AlypisTnf6levaKgbzop8eY0cUCuI2jpadOeyu1SY45pPSuJdRmd2LCeNGGg0SBbco0p8
	 RHa31Vo6ipsJY5YvXRjkF9QqArlAjnreGbCfU+S1drTjBsTa0OjMetMz7dSRJ04k7w50z
	 Na9X3KYd5s4zNlAHczh1ycJFjIa97EbRZJnuXfoQdNJL64ztYdwLu8ZW/SAtQH19HnO6h
	 dijvNoXATx5NTx7M9Bg7AU2Ipwhzx9n01TvyDjc604luyFbq+nu/XnWm2w1pyk1tkWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797088306;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WJ3AaoY8tmIHI2JQrs7//JRszLLKkdiZvDMPX+Ovgf4=;
	b=kXo3XC1SqzN+amQv8J9MNZdVH/Zp+LBEYwBIydePmc+gAr0lYYTd/lamWB75aiMmU1Zi
	 +7imdrAx3pxrQ4VZf4f/ClhfQyjh3QSlarNOTHc72k90Om2IVQIRwWNWqIzN+MFlqYnji
	 w2QI+LmMIs+bu1WRG7C+gfDQVGvmMRDf7SgMyTgGVFdD7M7Kkkh6XBYex9A3d6lPe+6EP
	 qSdmAja6V5VE4gjUmhrpmJxxBo9/me9B7FSQLQWm5IlpTqexjdDFn7hKCqKUKM3J6gKBz
	 Fy+WhW2qp/G3D0f3FFhFo8H4TiQ9XBMS3q7Gq/8E723MfYn01GUY43i8dQPr2/T1FmQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bSeZa/ep";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797088306;
	bh=WJ3AaoY8tmIHI2JQrs7//JRszLLKkdiZvDMPX+Ovgf4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ymkoM/lu6PfRVG/ntKbrEAh6cBfwQ7jzM7OUWu+k7NEVchSbaPjsTiXsRX7g4nO0w
	 UJkXyPuiIdJZLJdX+EVaLgxWeWNMgs9WWav6NRlvCQ745z4qztO/kmBT3WomvsiQ96
	 kKK1nZPuuu1FyAW20ZweZAsAj/BdwnafEHxySlSF6X9JUJAHIxYMEUIKYxC/ihowTP
	 1lgRoDcGX21jYz9zynNWqVz8B6WEfQRGfRZ06U02ZOPgickl79VFGKNuZg0wYHI4Xs
	 U5dccmJLUmpLIM1iX7pcXpzCrYeGlezM26OKH5XbGPvg2f53B2S4vqDydm9x+i2O1R
	 gViYpLs2dGOVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 68615606EC;
	Sat, 12 Dec 2026 15:11:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BCEE7325
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AF2E6606DA
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VsF03rR-iAo4 for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 15:11:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 65EF5606C4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=bSeZa/ep
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 65EF5606C4
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 080E643F14;
 Sat, 12 Dec 2026 15:11:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F2BF1F00936;
 Sat, 12 Dec 2026 15:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797088301;
 bh=WJ3AaoY8tmIHI2JQrs7//JRszLLKkdiZvDMPX+Ovgf4=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=bSeZa/epQX0Dr2bieTokXJD33T9xA5gwabVH3JWb8Bc91I6F21NIwJupx5vep4dUW
 kfMWj0zkBkE73FcIVY8bSAiTCmG63MjWcwCLKbQFoYZdR7KXIpt9qecLKinoTv81Dv
 BFUjnLoieoL6oWbTdFgoivB0BEOMCQdkUxaluku2R8dTgaB9Q6NycLowQhiTc6dMOX
 0B9EoByVbDmkEdeKcWt+Zft/crLbetzLohvz08YJwK8FjfU9c9SzdRr4iHFfqL1+tk
 lSiY056Jqodt4baUYufJioegGKGkh/qCRxYPkak9E/oExK6somLqQpMURZyKghgRa9
 GYXtx8ySO4H3w==
Subject: Re: [PATCH net-next v2 11/11] selftests: xsk: add a case of invalid
 USO requests
From: netdev-bot+sashiko@kernel.org
To: magnus.karlsson@intel.com
Cc: netdev@vger.kernel.org, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 bjorn@kernel.org, kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org, 
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com
Date: Sat, 12 Dec 2026 15:11:40 +0000
Message-ID: <179708830061.3148.6353118651756564520@kernel.org>
In-Reply-To: <20261208120959.1194255-12-magnus.karlsson@intel.com>
References: <20261208120959.1194255-12-magnus.karlsson@intel.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The valid USO_INV_MAX_SEGS request uses a hard-coded 64-byte
  segment size (USO_MIN_SEG_SIZE).
- [Low] USO_INV_HDR_TOO_LONG does not isolate the XSK_TX_USO_MAX_HEADER
  limit it is meant to cover.
- [Low] USO_INV_UDP_OFFSET is documented as 'The UDP header further from
  the IP header than the IP header says'.
- [Low] The USO_INV_SPLIT_HEADER request is built from frame contents the
  test never writes.
- [Low] testapp_uso_inv() can skip the whole USO_INV_REQUESTS case for a
  reason the commit message does not mention.
- [Low] The new struct uso_req field comment says seg_size is '0 for
  USO_SEGMENT_SIZE, and a multiple of 4'.

--

selftests: xsk: add a case of invalid USO requests

This commit adds the USO_INV_REQUESTS case to the xsk selftests. Valid
two-segment USO requests alternate with invalid ones that the kernel must
drop and count in tx_invalid_descs, alongside valid requests at the
limits. struct uso_req gains a segment size and an invalid flag, and
pkt_stream_uso() now takes the Tx metadata function.

> diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
> index 00d04663b28fc..6193381820dfa 100644
> --- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
> +++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c
> @@ -2684,6 +2684,10 @@ struct uso_req {
>  	u32 words;
>  	u32 nb_frags;
>  	u32 desc_len[USO_MAX_DESCS - 1];
> +	/* Segment size, 0 for USO_SEGMENT_SIZE, and a multiple of 4 */
> +	u32 seg_size;

[Severity: Low]
This isn't a bug, but some of the initializers added in uso_inv_init()
don't match this comment:

USO_INV_SEG_SIZE_ABOVE_MTU:
    req->seg_size = max_payload + 1;

USO_INV_DATAGRAM_ABOVE_MTU:
    req->seg_size = PKT_HDR_PAD + req->words * sizeof(u32);

The first is 1473 at an MTU of 1500 over IPv4. The second is always 2 mod
4. USO_INV_MAX_SEG_SIZE, which is valid, is a multiple of 4 only because
test->mtu is fixed at ETH_DATA_LEN.

Nothing relies on this today, because invalid requests get a single RX
entry with payload_off 0. Could the comment say that the multiple of 4
applies only to valid requests?

> +	/* Dropped by the kernel, so not received */
> +	bool invalid;
>  };

[ ... ]

> @@ -2838,12 +2854,330 @@ int testapp_uso_mb(struct test_spec *test)

[ ... ]

> +static int uso_inv_init(struct test_spec *test)
> +{

[ ... ]

> +	uso_tx_mtu = test->mtu;
> +	if (test->mode == TEST_MODE_SKB && ifobj_is_local(ifobj_tx))
> +		uso_tx_mtu = max_t(u32, uso_tx_mtu, ifobj_tx->dev_mtu);
> +	max_payload = uso_tx_mtu - ip_hdr_len - sizeof(struct udphdr);
> +
> +	for (k = 0; k < USO_INV_MAX; k++) {

[ ... ]

> +		case USO_INV_SPLIT_HEADER:
> +			req->nb_frags = 2;
> +			req->desc_len[0] = hdr_len - 1;
> +			break;

[Severity: Low]
Are any headers written into the first descriptor of this request?
desc_len[0] is 41 bytes over IPv4 and 61 over IPv6. Both are below
MIN_PKT_SIZE, so pkt_generate() returns before it calls gen_pkt_hdr():

tools/testing/selftests/net/lib/xsk/test_xsk.c:pkt_generate() {
    ...
	if (len < MIN_PKT_SIZE)
		return;

	if (!bytes_written) {
		gen_pkt_hdr(xsk, data, pkt_nb, total_len);
    ...
	} else {
		bytes_written -= PKT_HDR_SIZE;
	}
    ...
}

That leaves the Ethernet, IP and UDP fields with whatever the UMEM frame
last held. uso_tx_meta() still writes udp->check at data + thoff + 6, and
the second byte of it lands one byte past the end of the descriptor.

For the second descriptor, bytes_written is hdr_len - 1, which is less
than PKT_HDR_SIZE. The subtraction wraps, so the payload indices are
garbage.

Today the intended check rejects the request first. In copy mode that is
thoff + sizeof(struct udphdr) > desc->len in xsk_skb_metadata(). In
zero-copy mode it is header_len > descs->len in xsk_tx_uso_parse().

If those checks were broken, wouldn't the stale headers still fail
xsk_tx_uso_validate(), so the case would pass anyway? Could the headers
of this request be generated explicitly so that only the split is wrong?

> +		case USO_INV_MAX_SEGS:
> +		case USO_INV_MAX_SEGS_PLUS_ONE:
> +			/* The pad takes the payload to 2 bytes below a multiple
> +			 * of the segment size, or 2 bytes above it.
> +			 */
> +			uso_inv_set_len(req, USO_MAX_SEGS * USO_MIN_SEG_SIZE / 4 -
> +					(k == USO_INV_MAX_SEGS));
> +			req->seg_size = USO_MIN_SEG_SIZE;
> +			req->invalid = k == USO_INV_MAX_SEGS_PLUS_ONE;
> +			break;

[Severity: Medium]
Will the valid USO_INV_MAX_SEGS request be dropped on NICs with a minimum
MSS above 64? idpf and gve DQO both advertise tx-udp-segmentation and
have a minimum MSS of 88.

hw_uso_tests runs with hw_tx_skb, so xsk.py also runs this case in the
tx-skb role on those NICs. In copy mode xsk_skb_uso() does:

net/xdp/xsk.c:xsk_skb_uso() {
    ...
	skb_shinfo(skb)->gso_segs = uso.gso_segs;
	if (netif_needs_gso(skb, netif_skb_features(skb)))
		return -EOPNOTSUPP;
    ...
}

idpf_features_check() strips GSO for a 64-byte gso_size:

	if (skb_shinfo(skb)->gso_size < IDPF_TX_TSO_MIN_MSS)
		features &= ~NETIF_F_GSO_MASK;

gve_features_check_dqo() does the same through gve_can_send_tso() with
GVE_TX_MIN_TSO_MSS_DQO. The caller then calls xsk_drop_skb(), which
counts all three descriptors in invalid_descs. There is no fallback to
software segmentation.

In zero-copy mode the minimum is checked only in the driver.
ice_xsk_uso_hw_limits_ok() rejects seg_size < ICE_TXD_CTX_MIN_MSS. The
case passes on ice only because that limit is exactly 64.

In both modes the request is never received, and tx_invalid_descs ends up
above the expected count. USO_INV_REQUESTS then fails instead of
skipping.

The commit message says:

  xsk.py skips the case if NETIF has a gso_max_segs below
  UDP_MAX_SEGMENTS, as the request of UDP_MAX_SEGMENTS segments is then
  dropped.

_setup_uso() has no matching check for the device's minimum MSS. Would a
larger segment size for this request, or a skip based on the minimum MSS,
avoid the failure?

[ ... ]

> +		if (req->nb_frags > USO_MAX_DESCS)
> +			return -EMSGSIZE;
> +	}

[Severity: Low]
Should the commit message mention this skip? In SKB mode uso_tx_mtu takes
ifobj_tx->dev_mtu. USO_INV_SEG_SIZE_ABOVE_MTU and
USO_INV_DATAGRAM_ABOVE_MTU size their payload from max_payload, using
descriptors of USO_MAX_DESC_LEN bytes.

On a TX device with an MTU above roughly 12.2k, nb_frags exceeds
USO_MAX_DESCS. uso_inv_init() then returns -EMSGSIZE, and
testapp_uso_inv() skips the whole case, including the requests that
don't depend on the MTU.

The commit message names only these skips:

  The longest requests take three descriptors, so the case binds with
  XDP_USE_SG and is skipped in zero-copy mode if the driver takes fewer
  frags per packet.

and the gso_max_segs check in xsk.py.

[ ... ]

> +	case USO_INV_UDP_OFFSET:
> +		meta->request.csum_start += 8;
> +		break;

[Severity: Low]
Does this case reach the IP header length checks it is meant to cover?
Only csum_start moves, so xsk_tx_uso_validate() reads uh->len from
payload bytes, and the UDP length check fires first:

net/xdp/xsk_tx_uso.c:xsk_tx_uso_validate() {
    ...
	udp_len = uso->len - thoff;
	uh = header + thoff;
	if (udp_len > U16_MAX || ntohs(uh->len) != udp_len)
		return -EINVAL;
    ...
		if (thoff - nhoff < sizeof(*iph) ||
		    iph->ihl < 5 || iph->ihl * 4 != thoff - nhoff ||
    ...
		if (thoff - nhoff != sizeof(*ip6h) ||
    ...
}

If the iph->ihl * 4 != thoff - nhoff check or the IPv6 40-byte check
were broken, this case would still pass.

USO_INV_IHL stops at ihl < 5, and USO_INV_NO_IP_HEADER stops at
thoff <= nhoff. Nothing in the case reaches the IPv4 equality check.
Over IPv6, only USO_INV_EXT_HEADER reaches the 40-byte check.

Could this case move the UDP header with csum_start and fix its length,
as USO_INV_EXT_HEADER does?

> +	case USO_INV_HDR_TOO_LONG:
> +		meta->request.csum_start = USO_MAX_HEADER;
> +		break;

[Severity: Low]
Is this case isolated from the other checks? A csum_start of 256 points
into the payload, so uh->len at offset 260 holds payload bytes rather
than len - 256. xsk_tx_uso_validate() then rejects the request on the
UDP length check.

In zero-copy mode xsk_tx_uso_parse() rejects it earlier:

	if (header_len > XSK_TX_USO_MAX_HEADER || header_len > descs->len)
		return -EINVAL;

If that limit were removed or off by one, the UDP length check would
still drop the request, and the case would still pass. A 264-byte copy
into the 256-byte header buffer would go unnoticed.

Copy mode has no 256-byte limit, since xsk_skb_uso() uses
pskb_may_pull(), so there the request is rejected only because it is
malformed.

Could the request be built so that only the header length is out of
range?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120959.1194255-1-magnus.karlsson%40intel.com
