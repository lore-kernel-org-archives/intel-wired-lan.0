Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3F7606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 15:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yD86ilAz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tn5ArB3N
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C774E40C24;
	Sat, 12 Dec 2026 15:11:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x04Eis-bEf-2; Sat, 12 Dec 2026 15:11:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CA30440AAB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797088304;
	b=hsDFK9an0GvOauPrHWVfP6iBPvYgZKHKgKOMiNubVaAh6Kf8Z36EvKV4Rjiy5zlFzrK+
	 anYYRJcgNckA6/CdwWJyVGnNTGk0VUWJs5RLttK5r3C52MkyeGat+R2IHM2bkvgUZ3B07
	 qqnK7ALx2Pto+iHnIfZb+freTSojRc2Yq2DSqPZBrifUggZBvZXXOtheS1CUDfAUAns/6
	 oJN4K/Zb4RUpT6KS/ueQhP3eX6hdC46wEzm3jwQ/ijP76lqSdzLHX3/mQ8N8PGhtIGQUb
	 2qnlAsZF4hOm4nKTnm6PUbeg4EipnheUZmQbDp0tqyvEMcWwcdqnY5v8mZ7E7AKWZNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797088304;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qqpiuyMhpQ7z8ObsCyh3UhVDoyuCEfjd2iX+9/3OCjI=;
	b=H063Omv/Fc8vlbN1ntctmZdiYJXd4broOMvzGceDtzjImpOxUCy3cbFS3F3pMsk9Sf+v
	 1PxllcsXnbnpMTTQ4qeHZt3ClysHkrfOfePd9LVreXQcYO7udE5PZBDZr6r3bA1ofuydd
	 zeAONV8Du4iQG82+BWVIYVVo118BxplOfrvM9VTzAUxJfxr6CIH2vDdz9w0E1O2v4ANfA
	 kJf8nsQ47GW185WNRZcTIwdiBQb6t+l379P+UetdB4tFF7DEu66xcsUwL8mtJptbGj2nJ
	 jREdc9WYVCHpeIoqkKcgcx5L4RmrcR25Pe2jrrinPEDbqdIwUn7NC4ye/VGsBxhtf8A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797088304;
	bh=qqpiuyMhpQ7z8ObsCyh3UhVDoyuCEfjd2iX+9/3OCjI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yD86ilAzFUc0sF+eOnmiEumqDfHFY5IPjerlrhldy0u2lDVVcrY4Ks1+7rUyM9Hxa
	 NIdyIIYkzZhPE5RUvnq4hJrn9TD0NY/wHy+Z7si/DvvYAikbgeti4lWNtiGdrOVgv7
	 Q+Kud7rtQGacr/L83zRn0KxRmlMlkTIcQkimlGoPX/hW9nqr4xGoecMOPkur6JujKX
	 gr/5hvaJ7mdIWnif0lV27OwnzuEMpg4l9TeVhWi0CNRGk7+a+7yOTqbqzDFyVzDbkx
	 +labI2dlMSnuAxmcwelt1+zjQVI91FdtjjADH9jfofMx+/HdXJ3wFcz6f4wGbZMdPP
	 8pOv792U0EiPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CA30440AAB;
	Sat, 12 Dec 2026 15:11:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A62D525E
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8CE4B606DA
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U56pPWPwW6LQ for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 15:11:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 82D43606C4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Tn5ArB3N
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 82D43606C4
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 40AC060220;
 Sat, 12 Dec 2026 15:11:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F1DE1F01565;
 Sat, 12 Dec 2026 15:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797088299;
 bh=qqpiuyMhpQ7z8ObsCyh3UhVDoyuCEfjd2iX+9/3OCjI=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=Tn5ArB3NyLygCR+yw/jBvFZa7Z+1uADsFf4yTrN7qjSZsN2EvDUI8kQ50xuoHDjYB
 tcpQ2FLK8oZDLaSGiY14MYDzEQO61w5LTh0G6gbtnFexIpAioDnlXtbtb0f65NmBQL
 l2LBrjsghq5UcYdRSJdsNRmD7g8HCsaVGtZT+DrMJIyXv5W+o8iomzNaFc4He0Xkvw
 vwkkSFypEekodbpeBAEKH6fjxNnvFCqqrKVxR/exmd7v++IOFHYIXCkGDcTvW6GFeE
 jbvwyqEL5XKex1dLw3nJHg+60w1EVUdSzlJg/XiZ74JSdULpAh4R5kGiK5pLapXotg
 p9lZFAN89w+4Q==
Subject: Re: [PATCH net-next v2 07/11] selftests: xsk: send packets with Tx
 metadata
From: netdev-bot+sashiko@kernel.org
To: magnus.karlsson@intel.com
Cc: netdev@vger.kernel.org, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 bjorn@kernel.org, kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org, 
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com
Date: Sat, 12 Dec 2026 15:11:37 +0000
Message-ID: <179708829768.3148.8257331737274849251@kernel.org>
In-Reply-To: <20261208120959.1194255-8-magnus.karlsson@intel.com>
References: <20261208120959.1194255-8-magnus.karlsson@intel.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] selftests: xsk: __send_pkts() calls tx_meta() without
  generated headers
- [Low] In __send_pkts()
  (tools/testing/selftests/net/lib/xsk/test_xsk.c), the new block…

--

selftests: xsk: send packets with Tx metadata

This adds tx_metadata_len to struct xsk_umem_info so the UMEM is created
with room for Tx metadata in front of each descriptor. It also adds a
tx_meta callback to struct pkt_stream. __send_pkts() uses the callback to
fill the metadata of each valid packet and to set XDP_TX_METADATA on the
first descriptor.

> diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
> index b1b6a248e333f..75eb4ee929ce2 100644
> --- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
> +++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c

[ ... ]

> @@ -1464,6 +1469,14 @@ static int __send_pkts(struct ifobject *ifobject, struct xsk_socket_info *xsk,
>  			if (pkt->valid)
>  				pkt_generate(xsk, umem, tx_desc->addr, tx_desc->len, total_len,
>  					     pkt->pkt_nb, bytes_written);
> +			if (!bytes_written && pkt->valid && pkt_stream->tx_meta) {
> +				void *data = xsk_umem__get_data(umem->buffer, tx_desc->addr);
> +				struct xsk_tx_metadata *meta = data - umem->tx_metadata_len;
> +
> +				memset(meta, 0, umem->tx_metadata_len);
> +				pkt_stream->tx_meta(meta, data, pkt, total_len);

[Severity: Medium]
Does tx_meta() always see generated headers here?

The comment on tx_meta_func_t says data is the first frag with the
generated headers. However, pkt_generate() returns early for short
descriptors, before gen_pkt_hdr() runs:

    if (len < MIN_PKT_SIZE)
        return;

    if (!bytes_written) {
        gen_pkt_hdr(xsk, data, pkt_nb, total_len);
        ...
    } else {
        bytes_written -= PKT_HDR_SIZE;
    }

If the first descriptor of a packet is shorter than MIN_PKT_SIZE,
gen_pkt_hdr() is never called, but __send_pkts() still calls
pkt_stream->tx_meta() on that frame. The Ethernet, IP and UDP headers
it sees are then zero, or stale from an earlier use of the frame.

Later in the series, USO_INV_SPLIT_HEADER in uso_inv_init() hits this.
It keeps the packet valid, sets tx_meta to uso_inv_tx_meta and uses
desc_len[0] = hdr_len - 1, which is 41 bytes for IPv4 and 61 for IPv6.
Both are below MIN_PKT_SIZE and PKT_HDR_SIZE, so uso_tx_meta() writes
udp->check into a frame without headers, one byte past tx_desc->len.

The second fragment goes wrong too. It takes the else branch with
bytes_written = hdr_len - 1, so bytes_written -= PKT_HDR_SIZE wraps
the u32. The payload is then generated from a bogus offset, and the
missing header byte is never written.

Today the kernel rejects this case through the split-header length
checks in xsk_skb_metadata() and xsk_tx_uso_parse(), so the test
passes. Now suppose that check regressed and the kernel pulled the
last header byte from the second fragment. The packet would still be
dropped because its IP and UDP headers are all zero, and
tx_invalid_descs would be bumped anyway. The negative test would then
pass for the wrong reason, and nothing later in the series fixes it.

Should pkt_generate() spread the headers over the fragments when the
first descriptor is shorter than PKT_HDR_SIZE, as they would appear on
the wire? Or, if this case is not meant to carry real headers, should
the comment on tx_meta_func_t say that the headers may be missing?

[Severity: Low]
This isn't a bug, but would a sanity check on the headroom here be
worthwhile?

In __send_pkts(), meta is computed as data - umem->tx_metadata_len and
written through memset() and tx_meta(). Nothing checks that tx_desc->addr
has that much room inside its own chunk.

The TX address comes from pkt_get_addr():

    return pkt->offset + umem_alloc_buffer(umem);

umem_alloc_buffer() hands out frame-aligned addresses starting at 0:

    addr = umem->next_buffer;
    umem->next_buffer += umem->frame_size;

Suppose a stream sets tx_meta but leaves pkt->offset below
tx_metadata_len, for example at the default of 0. For the frame at
address 0, the memset() would then write before the start of the UMEM
mapping. For any other frame, it would write into the tail of the
previous frame.

Right now the requirement is only stated in the comment on
struct pkt_stream::tx_meta.

This can't happen with this patch alone, since no stream sets tx_meta
yet. Later in the series, pkt_stream_uso() is the only code that sets
tx_meta. It sets tx_pkt->offset = USO_META_LEN and
umem->tx_metadata_len = USO_META_LEN, so it meets the requirement.

Should future stream builders get a check here, for example
pkt->offset >= umem->tx_metadata_len?

> +				tx_desc->options |= XDP_TX_METADATA;
> +			}
>  			bytes_written += tx_desc->len;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120959.1194255-1-magnus.karlsson%40intel.com
