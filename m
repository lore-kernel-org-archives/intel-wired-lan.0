Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BF4606A32E
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 15:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=YsKHBZ7K;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kd7H24Rn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C3EA840C2A;
	Sat, 12 Dec 2026 15:11:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NlxLbHRznK1x; Sat, 12 Dec 2026 15:11:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7EEF740C1D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797088295;
	b=oJq/kXPcrokos9K3BhkInEEQWayU2dtFD78PHwluiRIA1tXiyEycZ/oHsmudnvVYtvYU
	 QtTeEptw9divMMvlVfZTZZURhh2OoDaEIHErXeU/KNDsNfwuHqnJcMByBl+FSPQTtpBeo
	 2HKk/NZGtFG/IMPZUElfPYDbYe4bHaAMoo7VQWdY61Wicmjw49Amz40k0S1xtPSDvS/qB
	 mZA0yg1L9ygZejVsmgpDJU2ue6jzULsBzX1l1sOUKAEgZkX3IGrVvox2Ryj7vO9Iy8Ulg
	 avdsKSz2yMFraXNlMWgbPXASh3UMD3SjQ2e3X/htQcDZ+dGrXBP7xVIE1tHyGaDCmgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797088295;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=BSw6K+tafwDf6Ri2qonXwkiQ7r79LC0EpX3yM2M8dbY=;
	b=oIGQ7EvZQM/ofyYQ/2UGp48i5/wTYxk1TneInJD3/rKUZmnK49qPoTcxsQ6u874mZvqc
	 PA4j+ednmLSlvYIs0hwfrWP0qt5RZdcPTRQteyAmzTexruDk7vYyoyQO/2O0DoNGJuBq+
	 ZYwfs+bBfWBu1Jz17o05A9QeY145qQJKYWRmzOjnIzmClLPHeZV68xde/vCT/9+MBW5NA
	 wesshIA1wV8/n3TH+PwV0foWiFXKEnLG2+52EN8guR7X9M13R/oWomyfIjEKlROg5W04f
	 8stRAATdR3PiCaGwnNmgBhZNEGfPxU3LYoENY0DiQTNHCjTrZxlK/Mjdq9nGtsoTEgw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797088295;
	bh=BSw6K+tafwDf6Ri2qonXwkiQ7r79LC0EpX3yM2M8dbY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YsKHBZ7KW4yOwbc1RbV17PlTmVszkvKDc9QLppJJPd3g3hB5ppOctOYgRrp0LgcGA
	 S0Gpnw+BDCJ4hG37iwVdZ5ywrbOcfY6+D9Qkm+IV/sW7ghllQ7ndbzuxpcnGvJV8R/
	 T++piifap1oX6Q71DCKfziYU0e4IQ1fWRBPdGx6G/6QXlOsmpBFF804Rgtj+2a1QXd
	 o1Q9WNeL207fKu2s1lbyslsk1FNTKMbv/cUQgKqVX5hbwXI0ekOLzhibmT7aOtdfpQ
	 MMVObvPIcFf1DQ6AWNzM+JShZ+b1CugzVIhlf1Sj66GkOH4RkHMqcViC8gkfsFpaa+
	 zykEIvQQ2l3Fg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7EEF740C1D;
	Sat, 12 Dec 2026 15:11:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 34A5F25E
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 263D9400C2
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sXFKLQp_xX18 for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 15:11:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CBAA840098
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Kd7H24Rn
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CBAA840098
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BB346448EE;
 Sat, 12 Dec 2026 15:11:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C65691F00936;
 Sat, 12 Dec 2026 15:11:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797088291;
 bh=BSw6K+tafwDf6Ri2qonXwkiQ7r79LC0EpX3yM2M8dbY=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=Kd7H24RnuxePX+13pL3XVSg2p3FlH15bxULGBgs2V6JMTWDGEOWofyZmgye9VIrc7
 4azaRH2nd4+UZ5y76kg7mvv5od5A7HQ5I9hOLQZM0DxATiEUvfJq3DnmnmhcNosRxM
 /APeETnS4TgovoEIqIQ/HHuYcabjY+xLAyCKeXiOnL9nkYhD17vbWIrZ96AJtLcoOf
 A5bVkG/jq5oO4QiqWtKnv1QO+YHhOOr6am1N5h9Dc/hRUPyyyRntdFv0J4elcCQgSe
 hCnipLXDvAxDTMtukWQPiY2V7hqx9uwIgDKziT4KkUmvI3kjxj6jUD6frDYUXOhBb2
 42rUtMAdW0b9A==
Subject: Re: [PATCH net-next v2 01/11] xsk: add USO support for skb path
From: netdev-bot+sashiko@kernel.org
To: magnus.karlsson@intel.com
Cc: netdev@vger.kernel.org, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 bjorn@kernel.org, kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org, 
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com
Date: Sat, 12 Dec 2026 15:11:30 +0000
Message-ID: <179708829034.3148.10293275460123731686@kernel.org>
In-Reply-To: <20261208120959.1194255-2-magnus.karlsson@intel.com>
References: <20261208120959.1194255-2-magnus.karlsson@intel.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new USO section of Documentation/networking/xsk-tx-
  metadata.rst says: "Stacked devices such as VLAN, bonding, or macvlan…
- [Medium] xsk: unaligned 16-bit header loads in xsk_tx_uso_validate()
- [Medium] xsk: copy-mode USO drops packets on gso_partial_features
  devices

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  reaches it and adds the helper that would fix it.

--

xsk: add USO support for skb path

This adds UDP segmentation offload to the AF_XDP Tx metadata interface
for copy mode. A new XDP_TXMD_FLAGS_USO flag uses new segment_size and
network_offset fields. The request is turned into an SKB_GSO_UDP_L4 skb
that is validated and passed unsegmented to the bound device's driver.

> diff --git a/Documentation/networking/xsk-tx-metadata.rst b/Documentation/networking/xsk-tx-metadata.rst
> index ac15e5fddc6bf..5a002ddbb1af0 100644
> --- a/Documentation/networking/xsk-tx-metadata.rst
> +++ b/Documentation/networking/xsk-tx-metadata.rst

[ ... ]

> +AF_XDP never segments the packet itself. In copy mode, a request that
> +produces more than one datagram is rejected unless the bound device
> +advertises UDP segmentation offload, and the packet is passed to its driver
> +unsegmented. A request that fits in one datagram does not need the offload,
> +so its success does not show that the device supports USO. As with
> +``UDP_SEGMENT`` sockets, how the segmentation is carried out is up to the
> +driver, which may build the per-datagram headers in software. Stacked
> +devices such as VLAN, bonding, or macvlan advertise UDP segmentation
> +regardless of the lower device and forward the packet through the lower
> +device's qdisc, where it is segmented in software if the lower device lacks
> +the offload.

[Severity: Medium]
Multi-datagram requests are only accepted if NETIF_F_GSO_UDP_L4 is
still set in netif_skb_features(). gso_features_check() in
net/core/dev.c does:

	if (!(skb_shinfo(skb)->gso_type & SKB_GSO_PARTIAL))
		features &= ~dev->gso_partial_features;

xsk_skb_metadata() sets gso_type to SKB_GSO_UDP_L4 alone. On devices
that put NETIF_F_GSO_UDP_L4 in gso_partial_features, the bit is
therefore always cleared here. mlx5e_build_nic_netdev() and
aq_nic_ndev_init() do this for mlx5 and atlantic.

netif_needs_gso() then returns true. Every multi-datagram request on
those devices is dropped and counted in tx_invalid_descs.

Those devices still report tx-udp-segmentation as on, which is what
the new documentation tells users to check. ethtool does not show
which features are only offloaded as GSO partial, so an application
has no way to find out why its packets are counted as invalid.

As far as I can tell, UDP_SEGMENT sockets work on these devices
because __skb_gso_segment() falls back to GSO partial when the device
supports it. __dev_direct_xmit() goes through the same
validate_xmit_skb_list() path.

Is rejecting these devices intended? If so, could the documentation
and the commit message say that tx-udp-segmentation is not sufficient
when the device implements USO only as GSO partial?

[Severity: Medium]
Is this accurate for bonding?

bond_fix_features() starts from netdev_base_features(), which clears
NETIF_F_ONE_FOR_ALL. That mask includes NETIF_F_GSO_SOFTWARE, so
NETIF_F_GSO_UDP_L4 is cleared as well:

drivers/net/bonding/bond_main.c:bond_fix_features() {
    ...
	features = netdev_base_features(features);

	bond_for_each_slave(bond, slave, iter) {
		features = netdev_increment_features(features,
						     slave->dev->features,
						     mask);
	}
	features = netdev_add_tso_features(features, mask);
    ...
}

The bit only comes back if a slave has it in dev->features.
netdev_add_tso_features() only restores NETIF_F_ALL_TSO.

A bond over slaves without hardware USO would then not advertise
GSO_UDP_L4. In that case this check in xsk_skb_uso() rejects every
multi-datagram request:

	if (netif_needs_gso(skb, netif_skb_features(skb)))
		return -EOPNOTSUPP;

The request is then dropped and only counted in tx_invalid_descs, rather
than being segmented in software by the lower device as described here.

The VLAN case looks fine, since vlan_dev_fix_features() keeps
NETIF_F_GSO_SOFTWARE. Could bonding be dropped from this sentence, or the
text say that a bond only advertises USO when one of its slaves does?

[ ... ]

> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> index 48a835e535188..31658ab9d0240 100644
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c

[ ... ]

> @@ -1265,6 +1348,28 @@ static int __xsk_generic_xmit(struct sock *sk)
>  			continue;
>  		}
>  
> +		if (skb_shinfo(skb)->gso_type & SKB_GSO_UDP_L4) {
> +			err = xsk_skb_uso(skb);
> +			/* Descriptors already released to user space may be
> +			 * reused, so the packet can only be put back if none
> +			 * of them has been released. Otherwise it is dropped.
> +			 */
> +			if (err == -ENOMEM &&
> +			    xskq_cons_nb_unreleased(xs->tx) >=
> +			    xsk_get_num_desc(skb)) {
> +				/* Tell user-space to retry the send */
> +				xskq_cons_cancel_n(xs->tx, xsk_get_num_desc(skb));
> +				xsk_consume_skb(skb);
> +				err = -EAGAIN;
> +				goto out;
> +			}
> +			if (err) {
> +				xsk_drop_skb(skb);
> +				err = 0;
> +				continue;
> +			}
> +		}
> +

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. This
patch adds the xskq_cons_nb_unreleased() guard for the new -ENOMEM rewind.
Shouldn't the same guard also cover the NETDEV_TX_BUSY rewind a few lines
further down in __xsk_generic_xmit()?

		err = __dev_direct_xmit(skb, xs->queue_id);
		if  (err == NETDEV_TX_BUSY) {
			/* Tell user-space to retry the send */
			xskq_cons_cancel_n(xs->tx, xsk_get_num_desc(skb));
			xsk_consume_skb(skb);
			err = -EAGAIN;
			goto out;
		}

For a multi-buffer packet D1..Dn, ring->consumer can already have moved
past D1..Dk before the packet is complete. One way is that
xskq_cons_peek_desc() refreshes the ring:

	if (q->cached_prod == q->cached_cons)
		xskq_cons_get_entries(q);

and xskq_cons_get_entries()->__xskq_cons_release() publishes cached_cons
to ring->consumer.

The other way is that an earlier sendmsg() leaves with xs->skb pending.
That happens when max_tx_budget runs out or the completion queue is full
mid-packet, and the out: label then calls __xsk_tx_release().

If the driver queue is stopped at that point, can the TX_BUSY branch move
cached_cons below ring->consumer? At out:, cached_cons no longer matches
the value saved on entry, so __xsk_tx_release() would store the smaller
value into ring->consumer, and the consumer index would go backwards.

The kernel would then re-read Tx slots that user space has already
refilled. Could it send frames built from a mix of old and new
descriptors, and never complete the original D1..Dk buffers?

The new SKB_GSO_UDP_L4 skbs reach this branch right after xsk_skb_uso()
succeeds. They are likely to be large multi-buffer requests. The branch
is unchanged at the end of the series.

[ ... ]

> diff --git a/net/xdp/xsk_tx_uso.c b/net/xdp/xsk_tx_uso.c
> --- /dev/null
> +++ b/net/xdp/xsk_tx_uso.c
> @@ -0,0 +1,79 @@
> +// SPDX-License-Identifier: GPL-2.0
> +#include <net/ip.h>
> +#include <net/ipv6.h>
> +#include <net/udp.h>
> +#include <net/xsk_tx_uso.h>
> +
> +/**
> + * xsk_tx_uso_validate - validate a kernel-owned plain UDP header
> + * @header: kernel-owned buffer containing at least uso->header_len bytes
> + * @uso: packet length and metadata offsets; receives protocol and segment count
> + * @mtu: maximum output IP packet length
> + *
> + * The link-layer header is not parsed. The IP header starts at network_offset
> + * and its version selects IPv4 or IPv6. The caller must provide a nonzero
> + * segment_size other than GSO_BY_FRAGS and header_len equal to transport_offset
> + * plus the UDP header size.
> + *
> + * Return: zero on success or a negative error code.
> + */
> +int xsk_tx_uso_validate(const void *header, struct xsk_tx_uso_info *uso,
> +			u32 mtu)
> +{
> +	const struct xsk_tx_metadata *meta = &uso->metadata;
> +	u32 nhoff = meta->request.network_offset;
> +	u32 thoff = meta->request.csum_start;
> +	u32 udp_len, payload_len, network_len;
> +	const struct udphdr *uh;
> +	__be16 protocol;
> +
> +	if (nhoff < ETH_HLEN || thoff <= nhoff || uso->header_len < thoff ||
> +	    uso->len < uso->header_len)
> +		return -EINVAL;
> +
> +	/* The UDP lengths only depend on the offsets, so check them first. */
> +	udp_len = uso->len - thoff;
> +	uh = header + thoff;
> +	if (udp_len > U16_MAX || ntohs(uh->len) != udp_len)
> +		return -EINVAL;
> +
> +	network_len = uso->len - nhoff;
> +	switch (((const struct iphdr *)(header + nhoff))->version) {
> +	case 4: {
> +		const struct iphdr *iph = header + nhoff;
> +
> +		if (thoff - nhoff < sizeof(*iph) ||
> +		    iph->ihl < 5 || iph->ihl * 4 != thoff - nhoff ||
> +		    ip_is_fragment(iph) ||
> +		    ntohs(iph->tot_len) != network_len)
> +			return -EINVAL;
> +		protocol = htons(ETH_P_IP);
> +		uso->l4_protocol = iph->protocol;
> +		break;
> +	}
> +	case 6: {
> +		const struct ipv6hdr *ip6h = header + nhoff;
> +
> +		if (thoff - nhoff != sizeof(*ip6h) ||
> +		    ntohs(ip6h->payload_len) != network_len - sizeof(*ip6h))
> +			return -EINVAL;
> +		protocol = htons(ETH_P_IPV6);
> +		uso->l4_protocol = ip6h->nexthdr;
> +		break;
> +	}
> +	default:
> +		return -EPROTONOSUPPORT;
> +	}
> +	uso->protocol = protocol;
> +	if (uso->l4_protocol != IPPROTO_UDP)
> +		return -EINVAL;
> +	payload_len = udp_len - sizeof(*uh);
> +	if (payload_len > meta->request.segment_size * UDP_MAX_SEGMENTS ||
> +	    uso->header_len - nhoff +
> +	    min_t(u32, payload_len, meta->request.segment_size) > mtu)
> +		return -EINVAL;
> +
> +	uso->gso_segs = max_t(u32, 1, DIV_ROUND_UP(payload_len,
> +						   meta->request.segment_size));
> +	return 0;
> +}

[Severity: Medium]
xsk_skb_metadata() takes network_offset and csum_start straight from
the Tx metadata. It only checks their order and that the UDP header
fits in desc->len. Nothing requires either offset to be even.

The header passed in here is skb->data, which is aligned. With
network_offset = 15 and csum_start = 35, for example, ntohs(uh->len)
is a 16-bit load from an odd address. The same goes for iph->frag_off
in ip_is_fragment(), iph->tot_len and ip6h->payload_len further down.

Architectures without hardware unaligned access behave in one of two
ways:

- Some trap and emulate the load with a warning.
- Some do not fix up unaligned kernel loads at all: OpenRISC, Hexagon,
  ARC without CONFIG_ARC_USE_UNALIGNED_MEM_ACCESS, and Nios II without
  CONFIG_NIOS2_ALIGNMENT_TRAP. There the load oopses or loops in the
  fault handler.

CONFIG_UBSAN_ALIGNMENT warns as well. CAP_NET_RAW in a user namespace
is enough to create a veth, bind a copy-mode socket with 16 bytes of
Tx metadata and send such a descriptor.

xsk_skb_uso() calls xsk_tx_uso_validate() before __vlan_get_protocol()
compares depth with network_offset. The Ethernet and VLAN headers
always end at an even offset, so an odd network_offset would fail that
check anyway. But that only happens after the loads here have been
done.

Could xsk_skb_metadata() reject odd network_offset and csum_start
values? Or should xsk_tx_uso_validate() use get_unaligned_be16() for
these fields? The zero-copy patch later in the series reuses this
function without the VLAN check. xsk_tx_uso_parse() and
xsk_tx_uso_prepare_headers() access the same headers, so the answer
probably needs to cover those too.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120959.1194255-1-magnus.karlsson%40intel.com
