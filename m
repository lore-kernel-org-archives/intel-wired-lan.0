Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDA5606A329
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 15:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=8N6Qy+u9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKsPpdPK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D8C280C86;
	Sat, 12 Dec 2026 15:11:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uOEoNNWI8gng; Sat, 12 Dec 2026 15:11:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6C7B380CBC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797088297;
	b=Uz3pkvMqPCwtCvW0LzYEC8GDMWg1m94pJV88JiFKavKPHJ7a42wYsPx2HCzE7vhqLhLM
	 VwRxZ8EnQII8uK1VS3gMHM69WgqKpZIfee15L3vMGwPM+0jx7GEb050cb0oyPmAT3LWtj
	 wNeqQVHmveItRYep/kUfdNZ3B6y2PbYfga3r+qfNYmvHhdnL2X3KPA2bV5RpqHPnecOh7
	 pGQ+MTRqGRhaQoyi6f0hlJt/Gp3zOaGxoSYupuP2JJkpXxYouboCtK1JRfzdAq+Qhp3WC
	 eFyJ60XkiObXjhbqejFQ+JD25cs6sDp34NMsl8AaZkXl09DvYJLOQQYX/mwVow5k++w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797088297;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zuK8+Ltdw933HUfDPTHYYY4RgHnI+mKk9UvmYAPdgwg=;
	b=R/92teeLtsQu2S0/4pFPD8aP2uH5Q37ZOuZGn2+IlsAybKqm5TRgMb7sanvMcChjvZWY
	 Ug8vu7hbwMuOXbXwIeOg9NbYFDX2OH8i0fGDsJ0ZbPuiEMcB7UtQr7JrZfdXyUfpqTLqt
	 gjUIa9IgGWSoM5ttm6tYG2IHCPAu4RqEV1ALn1vNv7C5L2XEJXFoP7QfBiRhcPa0wvOz9
	 WxNJ3gKzmnK2VnK9iKoRC/WAT8/R+U9nPG3rbQkHgJEw7/LqEkSbz2smD6zXPq8HJ/eAj
	 3lCIc7R8SdkPaLPG/sMXJ7sEwtayORfsRKJ58dnuSJs/Ge46asXl98iUoGZrp0R7FBA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797088297;
	bh=zuK8+Ltdw933HUfDPTHYYY4RgHnI+mKk9UvmYAPdgwg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=8N6Qy+u959kFmOoUAjKTxRDx1WRBJdy8jXKziUhWHQfZhYbKHDBLglzfyMZFdsfyH
	 x6brsiWlhSj3XDTTmyDggt3k9w3KZFUTOXaP4HIdM6Zz63/zSFQQFA4X4rKpEWDfQu
	 2S7CvMFMhBjycB2x4ofGZYJ0yMMrJiTXdW0o3G7D8liiNSYi86/sitfpKd3PZHPC6R
	 +AXZxawxasZeor+89CaeX39kxJuJmfVAi1KnOeNoE+kiKp8kSbIWjr5FYOOwKxb4WY
	 th5ckixLRgfAk0VbRc3wkrLVAP/+pvtL+meWyPOwlbESIAedxBtkl+Pl5lxLJR4h+G
	 hayduSeoJp2IA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6C7B380CBC;
	Sat, 12 Dec 2026 15:11:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 64BC025E
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 62798606AE
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9uV2twv6GWiA for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 15:11:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 24826606A2
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=QKsPpdPK
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 24826606A2
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 382A744D98;
 Sat, 12 Dec 2026 15:11:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F2521F00936;
 Sat, 12 Dec 2026 15:11:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797088293;
 bh=zuK8+Ltdw933HUfDPTHYYY4RgHnI+mKk9UvmYAPdgwg=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=QKsPpdPKerz4VtPWz7n1NgDMLZ5zcAmzw1N5isPg+D9Q4/BxBdUZugP7OO2CWh3fu
 /+JvTbtz5+oy/Fjf/n7zrnrwIweLkQB3Wrk2lwIpyCv9ZIAaivOmrV//bL0iTmaAoF
 Gqmh7Io/+YkuI2mniF8ECQAJL1ZjWnJ68Gq+vT/3xKCRgynbycFnuYUom/bYgmtG+d
 ZnVAJTTuvL/PaETlr1+SbZKAvLKXiUxW6ISjRUmKXbwAOKpnPT50Go9RK57/THid6h
 OuVc9o0RqAU2uBDNvznhz7u2fS98WtFZs12hgZyg9mFZVDoLFLgYzaQ5j4OthrzqeR
 Kj0J5PtCEgUkQ==
Subject: Re: [PATCH net-next v2 02/11] xsk: add USO support for zero-copy
 drivers
From: netdev-bot+sashiko@kernel.org
To: magnus.karlsson@intel.com
Cc: netdev@vger.kernel.org, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 bjorn@kernel.org, kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org, 
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com
Date: Sat, 12 Dec 2026 15:11:31 +0000
Message-ID: <179708829181.3148.8503541211273360072@kernel.org>
In-Reply-To: <20261208120959.1194255-3-magnus.karlsson@intel.com>
References: <20261208120959.1194255-3-magnus.karlsson@intel.com>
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] xsk: unaligned header accesses from odd USO offsets in
  xsk_tx_uso_parse()
- [Medium] xsk: xsk_tx_metadata_request() fails to reject
  XDP_TXMD_FLAGS_USO

--

> diff --git a/net/xdp/xsk_tx_uso.c b/net/xdp/xsk_tx_uso.c
> --- a/net/xdp/xsk_tx_uso.c
> +++ b/net/xdp/xsk_tx_uso.c
> @@ -77,3 +79,113 @@ int xsk_tx_uso_validate(const void *header, struct xsk_tx_uso_info *uso,
>  						   meta->request.segment_size));
>  	return 0;
>  }
> +EXPORT_SYMBOL_GPL(xsk_tx_uso_validate);
> +
> +/* Zero-copy drivers get no skb, so check what netif_skb_features() checks
> + * in copy mode: the feature and the GSO limits of the device.
> + */
> +static bool xsk_tx_uso_dev_ok(const struct net_device *dev,
> +			      const struct xsk_tx_uso_info *info)
> +{
> +	u32 max_size = info->protocol == htons(ETH_P_IPV6) ?
> +		       READ_ONCE(dev->gso_max_size) :
> +		       READ_ONCE(dev->gso_ipv4_max_size);
> +
> +	return (READ_ONCE(dev->features) & NETIF_F_GSO_UDP_L4) &&
> +	       info->gso_segs <= READ_ONCE(dev->gso_max_segs) &&
> +	       info->len < max_size;
> +}
> +
> +/**
> + * xsk_tx_uso_parse - snapshot and validate an AF_XDP USO packet
> + * @pool: pool owning the validated descriptors
> + * @descs: kernel-owned descriptors, starting at the beginning of a packet
> + * @nr: nonzero number of descriptors, including the final EOP descriptor
> + * @info: receives the snapshotted metadata and the parsed header layout
> + * @header: storage for at least XSK_TX_USO_MAX_HEADER bytes of packet header
> + *
> + * Metadata is snapshotted before using its offsets. The packet header is
> + * copied exactly once, before any parsing. @header must remain valid until
> + * DMA completes if this packet is transmitted.
> + *
> + * Return: 1 for a valid USO request, 0 without USO, or a negative error code.
> + */
> +int xsk_tx_uso_parse(struct xsk_buff_pool *pool, const struct xdp_desc *descs,
> +		     u32 nr, struct xsk_tx_uso_info *info, void *header)
> +{
> +	struct xsk_tx_metadata *meta = &info->metadata;
> +	struct xsk_tx_metadata *user_meta;
> +	u32 header_len, len = 0, i;
> +	u64 flags;
> +	int err;
> +
> +	user_meta = xsk_buff_get_metadata(pool, descs->addr, descs->options);
> +	if (!user_meta)
> +		return 0;
> +	memcpy(meta, user_meta,

[Severity: Medium]
With this change pool->tx_uso_supported stays true in zero-copy mode
on drivers that set tmo_supports_uso. xsk_buff_valid_tx_metadata()
therefore now accepts XDP_TXMD_FLAGS_USO there.

xsk_tx_metadata_request() relies only on that check, so for such a
driver it no longer treats USO metadata as invalid. It will call
tmo_request_checksum(), tmo_request_timestamp() and
tmo_request_launch_time() for a frame that goes out unsegmented, and it
leaves *pmeta set for timestamp completion. This happens even for
combinations that xsk_tx_uso_parse() rejects, like USO with TIMESTAMP
or LAUNCH_TIME.

I can see two ways a driver gets there:

  - The fallback described in xsk-tx-metadata.rst. A tx-uso-zc driver
    that cannot offer USO in some configuration is supposed to ignore
    USO requests like drivers without tx-uso-zc. If it skips
    xsk_tx_uso_parse() and calls xsk_tx_metadata_request(), the
    metadata is honoured instead of ignored.
  - A double fetch. xsk_tx_uso_parse() snapshots the metadata, sees no
    USO flag and returns 0. The driver then calls
    xsk_tx_metadata_request() on the live UMEM copy, where user space
    may have set XDP_TXMD_FLAGS_USO in the meantime.

Nothing hits this today, as far as I can tell. The ice support later in
the series has no other tmo_* callbacks and does not call
xsk_tx_metadata_request(). But a driver like mlx5, igc, stmmac or
libeth would hit it as soon as it sets tmo_supports_uso.

The kernel-doc for tmo_supports_uso already says USO is not handled
through the callback dispatcher. Should xsk_tx_metadata_request()
explicitly ignore metadata that has XDP_TXMD_FLAGS_USO set, rather than
relying on pool->tx_uso_supported?

> +	       min_t(size_t, pool->tx_metadata_len, sizeof(*meta)));
> +	if (!(meta->flags & XDP_TXMD_FLAGS_USO))
> +		return 0;
> +	if (!xsk_buff_valid_tx_metadata(pool, meta, &flags) ||
> +	    !xsk_tx_uso_flags_valid(flags) ||
> +	    (flags & XDP_TXMD_FLAGS_LAUNCH_TIME))
> +		return -EOPNOTSUPP;
> +
> +	if (!meta->request.segment_size ||
> +	    meta->request.segment_size == GSO_BY_FRAGS ||
> +	    meta->request.network_offset < ETH_HLEN ||
> +	    meta->request.csum_start <= meta->request.network_offset ||
> +	    meta->request.csum_offset != offsetof(struct udphdr, check))
> +		return -EINVAL;
> +	header_len = (u32)meta->request.csum_start + sizeof(struct udphdr);
> +	if (header_len > XSK_TX_USO_MAX_HEADER || header_len > descs->len)
> +		return -EINVAL;
> +	for (i = 0; i < nr; i++) {
> +		if (check_add_overflow(len, descs[i].len, &len) ||
> +		    xsk_is_eop_desc(&descs[i]) != (i == nr - 1))
> +			return -EINVAL;
> +	}
> +
> +	info->header_len = header_len;
> +	info->len = len;
> +	memcpy(header, xsk_buff_raw_get_data(pool, descs->addr), header_len);
> +	err = xsk_tx_uso_validate(header, info, READ_ONCE(pool->netdev->mtu));
> +	if (err)
> +		return err;
> +	if (info->gso_segs > 1 && !xsk_tx_uso_dev_ok(pool->netdev, info))
> +		return -EOPNOTSUPP;
> +	return 1;
> +}
> +EXPORT_SYMBOL_GPL(xsk_tx_uso_parse);
> +
> +/**
> + * xsk_tx_uso_prepare_headers - prepare the copied header for hardware USO
> + * @info: layout of a request validated by xsk_tx_uso_parse()
> + * @header: header copied by xsk_tx_uso_parse()
> + *
> + * Call once after validation and before syncing the header for DMA. Removes
> + * the aggregate length from the partial UDP checksum seed and clears IP
> + * length/checksum fields for the segmentation engine. Single-datagram headers
> + * are unchanged.
> + */
> +void xsk_tx_uso_prepare_headers(const struct xsk_tx_uso_info *info,
> +				void *header)
> +{
> +	const struct xsk_tx_metadata *meta = &info->metadata;
> +	struct udphdr *uh = header + meta->request.csum_start;
> +	struct iphdr *iph = header + meta->request.network_offset;
> +
> +	if (info->gso_segs == 1)
> +		return;
> +
> +	if (iph->version == 4) {
> +		iph->tot_len = 0;
> +		iph->check = 0;
> +	} else {
> +		((struct ipv6hdr *)iph)->payload_len = 0;
> +	}
> +	csum_replace_by_diff(&uh->check,
> +			     (__force __wsum)htonl(info->len -
> +						   meta->request.csum_start));
> +}
> +EXPORT_SYMBOL_GPL(xsk_tx_uso_prepare_headers);

[Severity: Medium]
xsk_tx_uso_parse() only checks that network_offset is at least
ETH_HLEN and that csum_start lies beyond it. Nothing stops user space
from passing an odd network_offset, say 15, with a matching odd
csum_start (35 for IPv4, 55 for IPv6), and the request still passes
validation. Since ihl * 4 and sizeof(struct ipv6hdr) are multiples of
four, csum_start is odd whenever network_offset is.

The header buffer the driver supplies will normally be at least 2-byte
aligned. So xsk_tx_uso_validate() then does plain 16-bit loads at odd
addresses through struct udphdr, iphdr and ipv6hdr pointers:

  - uh->len
  - iph->tot_len
  - iph->frag_off, via ip_is_fragment()
  - ip6h->payload_len

xsk_tx_uso_prepare_headers() does plain 16-bit stores to tot_len, check
and payload_len, and a read-modify-write of uh->check in
csum_replace_by_diff().

The consequences:

  - Without CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS, this is an
    alignment trap per packet in the NAPI Tx path.
  - With CONFIG_UBSAN_ALIGNMENT it splats on every architecture.
  - Copy mode has the same problem, as xsk_tx_uso_validate() runs
    there before __vlan_get_protocol() looks at the link-layer
    header.

Hardware that encodes the MAC header length in 16-bit words cannot
express an odd offset at all. So every zero-copy driver would have to
reject it on its own, after the core has already parsed the header.

Should an odd network_offset simply be rejected here, and in the copy
mode path? Or is there a use case for it that would require
get_unaligned()/put_unaligned() in xsk_tx_uso_validate() and
xsk_tx_uso_prepare_headers() instead?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120959.1194255-1-magnus.karlsson%40intel.com
