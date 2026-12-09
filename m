Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE07606A32D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 13:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=1BpbG5/e;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6rLJH+Q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C7B3C40505;
	Wed,  9 Dec 2026 13:41:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id thIr2cSncSlh; Wed,  9 Dec 2026 13:41:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1502D40525
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796823702;
	b=k8/+YGxHr0/AL3kAtAnyO4bsNMvUZslXhRVFjWvFDAbzOgnBusib69uE4iXU9Rqm9gUy
	 xendMSx7d9h8U9miKr9zAtWVRNTkKxAMhhQ+Rtqvl0bkzNQRFNzt5L5aHLXsXPbwifwoP
	 SyRBAd/O+tW5Er+0Sjq4VNkahZosBVzB8BgH8lDlM+zBDnQ6ioIv2c6hqdXTVn/BBqr5G
	 Jiwp5m5ppFb1FYW579cDiXzGDcYxx2BZDDgFIUlJ1Qu8MAKYth1qyjKiG+DqZVKT7otBN
	 G6z86Ok5P2gencqK6/xWZBjQlZOUOZIWE9MtesbrqNfnNPZ+eGtRpC3LlZp/2Zmm4Eg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823702;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qUVCNzd6BoqH5QacUT2uxNXyfAHVYTpZIQujkzIBmLQ=;
	b=PTwo7W7WLktP9AZWxol/6z2Pth7XNktKqPiiRRMcPacK6rk7nzRpIiUW/zgwhQ/49EUd
	 3J3R6KpGj5RtMqb8KgwIlSDhCEkt7J1nXI2zBC0TV2iMxVLInKUNU+klJ9tMKFoxxkv9s
	 MsSndQ+n0A9neK7tH75PxFxMT0ZYUi9Fl5CvsouzCybwaK10DFy0pCsFC7SSXsxXAKuBW
	 TbRU4gjJbo/dYz63ucFBlIpddqV+2miN1p3XPrHGYJtgOGyX1bRLz7THC6ao4d/z9aj1N
	 ojCObkHDwBQBevJQz+RcSt+5zJS7CwKSQXmsr/VporYcxcc10+ztui9sszIHxR2W2BA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796823702;
	bh=qUVCNzd6BoqH5QacUT2uxNXyfAHVYTpZIQujkzIBmLQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1BpbG5/eWs8i5EFA7/MN2tWf9EJzkVK1OqJ0tC8mA9yurXclPA8kN5ZSkDxShrlST
	 F4WXjNx3oS6UhOBKuQyJpB5yBdGRijN9AmOo2ClQof3mey9U946GqSqfsSa8TLEXGC
	 cPueb+oJUp64bOixmAntSKS3yuPt9D2DuJvHePERR8fNkS95guRccmMzdsOo/ba031
	 L16P4iGx08DBkL1GdYazi1DzPwHwY/iMaZcAUnbonaYdk1ZKsY6/VKUs8zLnOd9fq/
	 uGid2z1DGz53LA2E3JrpZ2gS7+w/nF7Qpdm/B60FNDYjcNUDBP6dcze6OYM98k3kqM
	 mG8n1BmP8Sc/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1502D40525;
	Wed,  9 Dec 2026 13:41:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 785AD1C6
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 13:41:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5EB2981046
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 13:41:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id leLvJYYEyEzi for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 13:41:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 977798103B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=bjorn@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=O6rLJH+Q
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 977798103B
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 13:41:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5C73C4116E;
 Wed,  9 Dec 2026 13:41:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B80221F0092B;
 Wed,  9 Dec 2026 13:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796823698;
 bh=qUVCNzd6BoqH5QacUT2uxNXyfAHVYTpZIQujkzIBmLQ=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=O6rLJH+Q+gDt4OFaZrIFrDmyim6HVxvDB2TeLbn7ahcn7ETE8vtIVxXuTK2JsZf24
 Byr/HgrNA2tL9YBy2SAjMAWHhOLRtm+f3snuIPsfNIV1o4SkK2CyIAflQVQ7LfEQ3C
 xEaGsZEdmb7fhPtPMwGncWrC+sQMigYwsGWcvzAMM84twuUMBLeNsF9fc/Sm9FwtYz
 pBnjHybTOaMX+4FII7PE/JFPD2Hz6QYz0mhRWcomdpmTa5jw03osgo3UcHBtCTemwR
 JRNYJ0iFOwDgsG5vddvcmVVdtjDush/S9MaV1NGOKpx7JFwE3VrYsdUt7ViHfztoWY
 8OmB6/mPkLOQA==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>, netdev@vger.kernel.org,
 magnus.karlsson@intel.com, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 kerneljasonxing@gmail.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Subject: Re: [PATCH net-next v2 01/11] xsk: add USO support for skb path
In-Reply-To: <20261208120959.1194255-2-magnus.karlsson@intel.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-2-magnus.karlsson@intel.com>
Date: Wed, 09 Dec 2026 14:41:35 +0100
Message-ID: <87wlpiwoz4.fsf@all.your.base.are.belong.to.us>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Magnus Karlsson <magnus.karlsson@intel.com> writes:

> Add UDP Segmentation Offload (USO) to the AF_XDP Tx metadata interface
> and implement it for copy mode. An application submits one Ethernet
> frame holding a single IP and UDP header followed by the aggregate UDP
> payload, and the device emits a train of MTU-sized UDP datagrams.
>
> The uAPI adds the XDP_TXMD_FLAGS_USO flag and splits the reserved u32 in
> the request part of struct xsk_tx_metadata into two u16 fields:
> segment_size, the L4 payload bytes per output segment, and
> network_offset, the L3 header offset. The fields are not specific to
> UDP, so that a later TCP segmentation offload can reuse them with a flag
> of its own. USO requires XDP_TXMD_FLAGS_CHECKSUM, with csum_start
> pointing at the UDP header, csum_offset at its checksum field and the
> checksum field seeded with the partial pseudoheader checksum of the
> aggregate packet. It cannot be combined with XDP_TXMD_FLAGS_TIMESTAMP or
> XDP_UMEM_TX_SW_CSUM. Launch time is supported and applies to the start
> of the segmented packet.
>
> The request is turned into a GSO skb of type SKB_GSO_UDP_L4. Before
> transmission, the headers are validated. The link layer is not parsed:
> the IP header starts at network_offset and its version selects
> unfragmented IPv4 or IPv6 without extension headers, followed by UDP.
> The IP and UDP lengths must describe the aggregate packet, every output
> datagram must fit the MTU, and the number of segments is limited to
> UDP_MAX_SEGMENTS. As skb drivers find L3 through the EtherType, the skb
> path also requires the EtherType, after any VLAN tags, to lead to the
> same IP header. A request that fits in one datagram is sent as an
> ordinary checksum offload request.
>
> network_offset is part of the uAPI because csum_start only locates L4,
> while segmentation also needs the start of L3: the device rewrites the
> IP header of every datagram and needs the L2 and L3 lengths, and on
> the skb path it becomes the network header. With it, the kernel does
> not need to understand the link layer, and the fields can be reused
> later. Any future tunnel segmentation extension to the uAPI could then
> treat network_offset as the outer L3 offset and csum_start as the
> inner L4 offset, adding only the outer L4 and inner L3 offsets.
>
> AF_XDP never segments these packets itself. A request that produces more
> than one datagram is rejected unless the bound device advertises
> NETIF_F_GSO_UDP_L4, and the GSO skb is passed to its driver unsegmented.
> As with UDP_SEGMENT sockets, how the segmentation is carried out is up
> to the driver. Stacked devices such as VLAN or bonding forward the
> packet to a lower device that may segment it in software.
>
> A new pool field, tx_uso_supported, records whether USO requests are
> accepted on a pool. It is set only for Ethernet devices (ARPHRD_ETHER)
> and a Tx metadata area large enough for a USO request, and is cleared
> when XDP_UMEM_TX_SW_CSUM is used.
>
> The metadata is copied once before it is used, as user space can change
> it at any time. A USO request that fails validation is dropped: its
> buffers are completed and counted in tx_invalid_descs. Errors in other
> Tx metadata keep failing sendmsg() and leave the descriptor on the Tx
> ring, so the existing behaviour for non-USO requests is unchanged. A USO
> request that cannot be processed for lack of memory is also left on the
> Tx ring, and sendmsg() fails with -EAGAIN, unless part of it was already
> released to user space, either by an earlier call or while peeking
> further descriptors. That part may already have been reused, so the
> request is then dropped.
>
> Zero-copy mode is not supported yet. As for any invalid Tx metadata,
> zero-copy drivers ignore the metadata of a USO request and send the
> frame unsegmented.
>
> The header validator works on a raw header copy instead of an skb, so
> that the zero-copy path in a later patch can reuse it. It lives in
> the new files net/xdp/xsk_tx_uso.c and include/net/xsk_tx_uso.h.
>
> Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>

Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
