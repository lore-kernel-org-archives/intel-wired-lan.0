Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1D6606A339
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 12:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=osEI+5yr;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZGN/3EyF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9D4BE80D9D;
	Tue,  8 Dec 2026 12:10:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SxJ0Bo_Y5Bbw; Tue,  8 Dec 2026 12:10:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 44D8480DA5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796731829;
	b=G54aGWE1D0QjA3UWrI8uLaEdm2rWtkvwgXGKdwFRliqP0848zaAFWOAVu5MDTOJQXkP9
	 ImjUPBwz8JMgzMP/LJtjeG9XNd0sKpPRLxypW9Yz6la/Uiunnha8knCrYrQnEt0na6Ja1
	 EeoL0NFQ9pWi2mb+Mlz39Ds9hTOaS+ojMvsBJ3ol9lNI2wkvN8I0GU+EEP3ZEx+BiWXRj
	 Lt/iBkzmlVm6AvLIievBY4Om1/GAbP6Ebkq22SLVmGzc8IthwxgqxwqN/NP9m1/SAYlt7
	 nOk/IOl2kVgkcRUUAar1mpjm1+tcwN4ENS/pWCE8Q/q/QzhFZZOjxC5oMazxd09mk1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731829;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=JF67jIZv7jGUqMxi1VuMaLzsA9JAXN2PyFsBWMIndcw=;
	b=rRkG1E8hBjG2Hsmz06qgNB74bcrO3MzCSqxnDWtXt7n2WgWPkCn+fDpnWUQmwmBhahUr
	 Vpa6FgzZYl2/8u7nEFyYFwZgvEbH1DrygJSrA2ZQETmbLNihXaOSRGeyEHIiBB6DQ/2F+
	 YyqCj4FPLOz5jF9Hh+maxjK7F/xXIG4/+2COEZN+xwSPwNxfKAxeFyOOVXlYqEnhb/C+H
	 Z9UQq+R/2RlbH9yTCAjaHPpBPkW/MgSl/NsgyLjJY/+h8qZxS0x5MR/MZHNTlyiHZSow0
	 UAAX8fxjptxhdDjpcuIuBOdIEeTG7H0JNTfFjSZX2Pp4vEkiA2fKCPINAeSDNnkuBpg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796731829;
	bh=JF67jIZv7jGUqMxi1VuMaLzsA9JAXN2PyFsBWMIndcw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=osEI+5yrr/JAWC5kFyZyG2S2AKvc5b1CsNu/3tDNH2sY3HKH6wkZtdHWX1LfbqpWY
	 LPafYq88mbaDx2FXaTDD24IuIqMgTsR9fIkCSOTQcde+DIfPhNwwhOM1q6Ys0MIawt
	 xJ5eAKoJqzIhlQ8+UwR4r+RpVCqTPTcVwNuHx/Iq7u3zik23qF4qc5upktV5fon5nY
	 AaQ+SIIaFtpbsMI0g3K6QWaKkiIRchowdm80FFD43Ums0E+5LV8Ut/xZWdXSUK1DrH
	 ksbSeKWvLDwQzxTAEgA7bsC9WkGMPP9enAHvfLQurjBN/UQNIAuKLJ8VGSFECOvoml
	 Cl6dbMSGoNNFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 44D8480DA5;
	Tue,  8 Dec 2026 12:10:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D17636A
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1EC5B400E5
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KbldQdokTesR for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 12:10:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5F4EE400AD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.19;
 helo=mgamail.intel.com; envelope-from=magnus.karlsson@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=ZGN/3EyF
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5F4EE400AD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731827; x=1828267827;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=JF67jIZv7jGUqMxi1VuMaLzsA9JAXN2PyFsBWMIndcw=;
 b=ZGN/3EyFbh/Hz4IPnFM/lUlR9vnaVhVnLeLZFo9k+BewCYwlnZFMSGJ+
 N+SCN3V9rnCkqfw36FUQAkYNowZLZD9lXbWsx/ju/N67MRAqhrmYftynj
 XyZ4nTxrDyK0/eEvx8KGeayWNdSGisKYhMydhxu4nUX8vlVjwNsw8cTfV
 sTAgnRtVSlUO5rDckjdUph1IRxzoOfULTd5Rms96Unw126FAgh+gWZWr2
 rT+EosEW3JfR3hGFj+JSGZ1OwKplO9A6jR3CPweR5vokaL7hRQvnI90xU
 vOntvia71Kp2CiyKEpPFjI5NajRApEPMqFQrCowMcQMlTQ1Om0gqhkwug g==;
X-CSE-ConnectionGUID: FJAv/JlHSfKo37TYbHsytw==
X-CSE-MsgGUID: IkhTsijfRdi5QZf/W7pmOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5692942"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5692942"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:10:26 -0800
X-CSE-ConnectionGUID: e4hVgsR7QP2dxli/A2wKOg==
X-CSE-MsgGUID: bZbNepdTQaagNCRXiCrtaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14837384"
Received: from boxer.igk.intel.com ([10.102.20.173])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 04:10:22 -0800
From: Magnus Karlsson <magnus.karlsson@intel.com>
To: netdev@vger.kernel.org, magnus.karlsson@intel.com,
 magnus.karlsson@gmail.com, maciej.fijalkowski@intel.com, sdf@fomichev.me,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, bjorn@kernel.org,
 kerneljasonxing@gmail.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Subject: [PATCH net-next v2 01/11] xsk: add USO support for skb path
Date: Tue,  8 Dec 2026 13:09:49 +0100
Message-Id: <20261208120959.1194255-2-magnus.karlsson@intel.com>
X-Mailer: git-send-email 2.38.1
In-Reply-To: <20261208120959.1194255-1-magnus.karlsson@intel.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add UDP Segmentation Offload (USO) to the AF_XDP Tx metadata interface
and implement it for copy mode. An application submits one Ethernet
frame holding a single IP and UDP header followed by the aggregate UDP
payload, and the device emits a train of MTU-sized UDP datagrams.

The uAPI adds the XDP_TXMD_FLAGS_USO flag and splits the reserved u32 in
the request part of struct xsk_tx_metadata into two u16 fields:
segment_size, the L4 payload bytes per output segment, and
network_offset, the L3 header offset. The fields are not specific to
UDP, so that a later TCP segmentation offload can reuse them with a flag
of its own. USO requires XDP_TXMD_FLAGS_CHECKSUM, with csum_start
pointing at the UDP header, csum_offset at its checksum field and the
checksum field seeded with the partial pseudoheader checksum of the
aggregate packet. It cannot be combined with XDP_TXMD_FLAGS_TIMESTAMP or
XDP_UMEM_TX_SW_CSUM. Launch time is supported and applies to the start
of the segmented packet.

The request is turned into a GSO skb of type SKB_GSO_UDP_L4. Before
transmission, the headers are validated. The link layer is not parsed:
the IP header starts at network_offset and its version selects
unfragmented IPv4 or IPv6 without extension headers, followed by UDP.
The IP and UDP lengths must describe the aggregate packet, every output
datagram must fit the MTU, and the number of segments is limited to
UDP_MAX_SEGMENTS. As skb drivers find L3 through the EtherType, the skb
path also requires the EtherType, after any VLAN tags, to lead to the
same IP header. A request that fits in one datagram is sent as an
ordinary checksum offload request.

network_offset is part of the uAPI because csum_start only locates L4,
while segmentation also needs the start of L3: the device rewrites the
IP header of every datagram and needs the L2 and L3 lengths, and on
the skb path it becomes the network header. With it, the kernel does
not need to understand the link layer, and the fields can be reused
later. Any future tunnel segmentation extension to the uAPI could then
treat network_offset as the outer L3 offset and csum_start as the
inner L4 offset, adding only the outer L4 and inner L3 offsets.

AF_XDP never segments these packets itself. A request that produces more
than one datagram is rejected unless the bound device advertises
NETIF_F_GSO_UDP_L4, and the GSO skb is passed to its driver unsegmented.
As with UDP_SEGMENT sockets, how the segmentation is carried out is up
to the driver. Stacked devices such as VLAN or bonding forward the
packet to a lower device that may segment it in software.

A new pool field, tx_uso_supported, records whether USO requests are
accepted on a pool. It is set only for Ethernet devices (ARPHRD_ETHER)
and a Tx metadata area large enough for a USO request, and is cleared
when XDP_UMEM_TX_SW_CSUM is used.

The metadata is copied once before it is used, as user space can change
it at any time. A USO request that fails validation is dropped: its
buffers are completed and counted in tx_invalid_descs. Errors in other
Tx metadata keep failing sendmsg() and leave the descriptor on the Tx
ring, so the existing behaviour for non-USO requests is unchanged. A USO
request that cannot be processed for lack of memory is also left on the
Tx ring, and sendmsg() fails with -EAGAIN, unless part of it was already
released to user space, either by an earlier call or while peeking
further descriptors. That part may already have been reused, so the
request is then dropped.

Zero-copy mode is not supported yet. As for any invalid Tx metadata,
zero-copy drivers ignore the metadata of a USO request and send the
frame unsegmented.

The header validator works on a raw header copy instead of an skb, so
that the zero-copy path in a later patch can reuse it. It lives in
the new files net/xdp/xsk_tx_uso.c and include/net/xsk_tx_uso.h.

Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>
---
 Documentation/networking/xsk-tx-metadata.rst |  99 ++++++++++++++
 MAINTAINERS                                  |   1 +
 include/net/xdp_sock_drv.h                   |  10 ++
 include/net/xsk_buff_pool.h                  |   5 +
 include/net/xsk_tx_uso.h                     |  30 +++++
 include/uapi/linux/if_xdp.h                  |  13 +-
 net/xdp/Makefile                             |   1 +
 net/xdp/xsk.c                                | 135 ++++++++++++++++---
 net/xdp/xsk_buff_pool.c                      |   7 +
 net/xdp/xsk_queue.h                          |   6 +
 net/xdp/xsk_tx_uso.c                         |  79 +++++++++++
 tools/include/uapi/linux/if_xdp.h            |  13 +-
 12 files changed, 382 insertions(+), 17 deletions(-)
 create mode 100644 include/net/xsk_tx_uso.h
 create mode 100644 net/xdp/xsk_tx_uso.c

diff --git a/Documentation/networking/xsk-tx-metadata.rst b/Documentation/networking/xsk-tx-metadata.rst
index ac15e5fddc6b..5a002ddbb1af 100644
--- a/Documentation/networking/xsk-tx-metadata.rst
+++ b/Documentation/networking/xsk-tx-metadata.rst
@@ -55,6 +55,12 @@ The flags field enables the particular offload:
   packet for transmission at a pre-determined time called launch time. The
   value of launch time is indicated by ``request.launch_time`` field of
   ``struct xsk_tx_metadata``.
+- ``XDP_TXMD_FLAGS_USO``: requests UDP segmentation offload.
+  ``request.segment_size`` specifies the L4 payload bytes per output segment,
+  which for USO is the UDP payload per datagram;
+  ``request.network_offset`` identifies the IP header. These two fields are
+  not specific to UDP, so that other segmentation offloads can reuse them
+  with flags of their own.
 
 Besides the flags above, in order to trigger the offloads, the first
 packet's ``struct xdp_desc`` descriptor should set ``XDP_TX_METADATA``
@@ -70,6 +76,74 @@ In this case, when running in ``XDP_COPY`` mode, the TX checksum
 is calculated on the CPU. Do not enable this option in production because
 it will negatively affect performance.
 
+UDP Segmentation
+================
+
+To request UDP segmentation offload (USO), bind the socket in
+``XDP_COPY`` mode and set ``XDP_TXMD_FLAGS_USO | XDP_TXMD_FLAGS_CHECKSUM``
+in the Tx metadata. Reserve at least 16 bytes of metadata and set
+``XDP_TX_METADATA`` on the first descriptor of the packet.
+
+Submit an Ethernet frame containing one IP header, one UDP header, and the
+aggregate UDP payload. Set ``request.network_offset`` to the IP header
+offset, ``request.csum_start`` to the UDP header offset, and
+``request.csum_offset`` to the UDP checksum field offset (6 bytes).
+Header offsets are measured from the first descriptor's packet-data address,
+excluding metadata. Set ``request.segment_size`` to the number of UDP payload
+bytes per output datagram, excluding headers; the last datagram may be
+shorter.
+
+USO is only available on Ethernet devices. ``request.network_offset``
+locates the IP header, and its version selects IPv4 or IPv6. In copy mode,
+the EtherType, after up to six VLAN tags, must lead to the same IP header,
+since drivers rely on it. IPv4 headers may carry options but must not be
+fragmented. In IPv6, the UDP header must directly follow the fixed header;
+extension headers are not supported.
+
+The IP and UDP lengths must describe the aggregate packet. Initialize the
+UDP checksum field with the partial pseudoheader checksum seed for that
+packet. The device generates the per-datagram lengths and UDP checksums and,
+for IPv4 segmentation, the IP header checksums. Supply a valid IPv4 header
+checksum as well, since a request that fits in one datagram uses ordinary
+checksum offload without segmentation.
+
+All headers through UDP must be in the first buffer. Multi-buffer packets
+use ``XDP_USE_SG`` and ``XDP_PKT_CONTD``, with metadata only on the first
+descriptor. Each output IP packet must fit the device MTU, and requests
+remain subject to the device's segmentation limits. Query
+``tx-udp-segmentation`` through ethtool to check whether skb UDP segmentation
+offload is enabled.
+
+AF_XDP never segments the packet itself. In copy mode, a request that
+produces more than one datagram is rejected unless the bound device
+advertises UDP segmentation offload, and the packet is passed to its driver
+unsegmented. A request that fits in one datagram does not need the offload,
+so its success does not show that the device supports USO. As with
+``UDP_SEGMENT`` sockets, how the segmentation is carried out is up to the
+driver, which may build the per-datagram headers in software. Stacked
+devices such as VLAN, bonding, or macvlan advertise UDP segmentation
+regardless of the lower device and forward the packet through the lower
+device's qdisc, where it is segmented in software if the lower device lacks
+the offload.
+
+A USO request that is rejected is dropped: its buffers are returned
+through the completion ring and counted in the socket's ``tx_invalid_descs``
+statistic. This is the only indication of the failure, whatever its cause:
+invalid metadata or headers, the MTU, segmentation limits, or a device
+without the offload. A request that cannot be processed for lack of memory
+is instead left on the Tx ring, and ``sendmsg()`` fails with ``EAGAIN``,
+unless part of a multi-buffer request was already released to user space;
+it is then dropped. Errors in other Tx metadata also fail ``sendmsg()`` and
+leave the descriptor on the Tx ring.
+
+USO cannot be combined with ``XDP_UMEM_TX_SW_CSUM`` or
+``XDP_TXMD_FLAGS_TIMESTAMP``.
+
+USO is not supported in ``XDP_ZEROCOPY`` mode. Zero-copy drivers ignore the
+Tx metadata of a USO request, as they do for any invalid Tx metadata, and
+send the frame unsegmented and without offloads. The request is then not
+dropped or counted in ``tx_invalid_descs``.
+
 Launch Time
 ===========
 
@@ -127,6 +201,31 @@ cycle time is set to 1 second, the horizon of the launch time ranges
 from 1 second to 2 seconds, depending on where the Qbv cycle is currently
 running.
 
+USO with launch time
+====================
+
+Add ``XDP_TXMD_FLAGS_LAUNCH_TIME`` to the USO and checksum flags and set
+``request.launch_time`` to schedule the segmented packet. This combination
+requires at least 24 bytes of Tx metadata.
+
+The launch time applies to the start of the segmented packet: the first
+output UDP datagram is scheduled, and subsequent datagrams follow according
+to the device's scheduling rules. This does not request per-datagram pacing
+or separate launch times.
+
+The skb path passes one unsegmented GSO skb and its launch time directly to
+the bound device's driver, bypassing that device's qdisc, including ETF.
+On stacked devices, the lower device's qdisc and software segmentation
+may still apply, as described above. The driver and selected queue
+must support UDP segmentation and launch time together. Separate support
+for either offload does not establish support for their combination.
+As with ordinary launch-time requests, drivers may ignore the time when
+scheduling is disabled or unsupported. Acceptance or Tx completion alone
+does not prove that a packet was transmitted at the requested time.
+
+The clock, queue configuration, and scheduling horizon requirements above
+also apply to USO launch-time requests.
+
 Querying Device Capabilities
 ============================
 
diff --git a/MAINTAINERS b/MAINTAINERS
index bfa5a7248973..283e7ab8c039 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30581,6 +30581,7 @@ F:	Documentation/networking/af_xdp.rst
 F:	include/net/netns/xdp.h
 F:	include/net/xdp_sock*
 F:	include/net/xsk_buff_pool.h
+F:	include/net/xsk_tx_uso.h
 F:	include/uapi/linux/if_xdp.h
 F:	include/uapi/linux/xdp_diag.h
 F:	net/xdp/
diff --git a/include/net/xdp_sock_drv.h b/include/net/xdp_sock_drv.h
index a40ad3f90f13..3625903241e6 100644
--- a/include/net/xdp_sock_drv.h
+++ b/include/net/xdp_sock_drv.h
@@ -263,6 +263,7 @@ xsk_buff_raw_get_ctx(const struct xsk_buff_pool *pool, u64 addr, u32 options)
 		XDP_TXMD_FLAGS_TIMESTAMP | \
 		XDP_TXMD_FLAGS_CHECKSUM | \
 		XDP_TXMD_FLAGS_LAUNCH_TIME | \
+		XDP_TXMD_FLAGS_USO | \
 	0)
 
 static inline bool
@@ -270,6 +271,8 @@ xsk_buff_valid_tx_metadata(const struct xsk_buff_pool *pool,
 			   const struct xsk_tx_metadata *meta, u64 *flags)
 {
 	*flags = READ_ONCE(meta->flags);
+	if ((*flags & XDP_TXMD_FLAGS_USO) && !pool->tx_uso_supported)
+		return false;
 	if (*flags & XDP_TXMD_FLAGS_LAUNCH_TIME)
 		if (pool->tx_metadata_len <
 		    offsetofend(struct xsk_tx_metadata, request.launch_time))
@@ -277,6 +280,13 @@ xsk_buff_valid_tx_metadata(const struct xsk_buff_pool *pool,
 	return !(*flags & ~XDP_TXMD_FLAGS_VALID);
 }
 
+/* USO requires checksum offload and cannot report a Tx timestamp. */
+static inline bool xsk_tx_uso_flags_valid(u64 flags)
+{
+	return (flags & XDP_TXMD_FLAGS_CHECKSUM) &&
+	       !(flags & XDP_TXMD_FLAGS_TIMESTAMP);
+}
+
 /**
  *  xsk_tx_metadata_request - Evaluate AF_XDP TX metadata at submission
  *  and call appropriate xsk_tx_metadata_ops operation.
diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 02e89350faf9..5a80229a6954 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -89,6 +89,11 @@ struct xsk_buff_pool {
 	bool uses_need_wakeup;
 	bool unaligned;
 	bool tx_sw_csum;
+	/* USO requests accepted: Tx metadata large enough for a USO request,
+	 * Ethernet device without SW checksum, and copy mode. Set when the
+	 * pool is bound.
+	 */
+	bool tx_uso_supported;
 	void *addrs;
 	/* Mutual exclusion of the completion ring in the SKB mode.
 	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
diff --git a/include/net/xsk_tx_uso.h b/include/net/xsk_tx_uso.h
new file mode 100644
index 000000000000..f23384077712
--- /dev/null
+++ b/include/net/xsk_tx_uso.h
@@ -0,0 +1,30 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _NET_XSK_TX_USO_H
+#define _NET_XSK_TX_USO_H
+
+#include <linux/errno.h>
+#include <linux/types.h>
+#include <net/xsk_buff_pool.h>
+
+/* Header offsets are relative to the start of the supplied Ethernet frame. */
+struct xsk_tx_uso_info {
+	struct xsk_tx_metadata metadata;
+	u32 len;
+	u16 header_len;
+	u16 gso_segs;
+	__be16 protocol;
+	u8 l4_protocol;
+};
+
+#ifdef CONFIG_XDP_SOCKETS
+int xsk_tx_uso_validate(const void *header, struct xsk_tx_uso_info *uso,
+			u32 mtu);
+#else
+static inline int
+xsk_tx_uso_validate(const void *header, struct xsk_tx_uso_info *uso, u32 mtu)
+{
+	return -EOPNOTSUPP;
+}
+#endif
+
+#endif
diff --git a/include/uapi/linux/if_xdp.h b/include/uapi/linux/if_xdp.h
index 50d67df78911..cb0fbcff8d04 100644
--- a/include/uapi/linux/if_xdp.h
+++ b/include/uapi/linux/if_xdp.h
@@ -134,6 +134,12 @@ struct xdp_options {
  */
 #define XDP_TXMD_FLAGS_LAUNCH_TIME		(1 << 2)
 
+/* Request UDP segmentation offload in XDP_COPY mode. Requires CHECKSUM.
+ * Segment size and IP header offset are in request.
+ * With LAUNCH_TIME, scheduling applies to the start of the segmented packet.
+ */
+#define XDP_TXMD_FLAGS_USO			(1 << 3)
+
 /* AF_XDP offloads request. 'request' union member is consumed by the driver
  * when the packet is being transmitted. 'completion' union member is
  * filled by the driver when the transmit completion arrives.
@@ -149,7 +155,12 @@ struct xsk_tx_metadata {
 			__u16 csum_start;
 			/* Offset from csum_start where checksum should be stored. */
 			__u16 csum_offset;
-			__u32 reserved;
+
+			/* Segmentation offload: XDP_TXMD_FLAGS_USO */
+			/* L4 payload bytes per output segment. */
+			__u16 segment_size;
+			/* L3 header offset from desc->addr. */
+			__u16 network_offset;
 
 			/* XDP_TXMD_FLAGS_LAUNCH_TIME */
 			/* Launch time in nanosecond against the PTP HW Clock */
diff --git a/net/xdp/Makefile b/net/xdp/Makefile
index 30cdc4315f42..b6109e0e5547 100644
--- a/net/xdp/Makefile
+++ b/net/xdp/Makefile
@@ -1,4 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0-only
 obj-$(CONFIG_XDP_SOCKETS) += xsk.o xdp_umem.o xsk_queue.o xskmap.o
 obj-$(CONFIG_XDP_SOCKETS) += xsk_buff_pool.o
+obj-$(CONFIG_XDP_SOCKETS) += xsk_tx_uso.o
 obj-$(CONFIG_XDP_SOCKETS_DIAG) += xsk_diag.o
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 48a835e53518..31658ab9d024 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -11,6 +11,8 @@
 
 #define pr_fmt(fmt) "AF_XDP: %s: " fmt, __func__
 
+#include <linux/if_arp.h>
+#include <linux/if_vlan.h>
 #include <linux/if_xdp.h>
 #include <linux/init.h>
 #include <linux/sched/mm.h>
@@ -22,6 +24,7 @@
 #include <linux/net.h>
 #include <linux/netdevice.h>
 #include <linux/rculist.h>
+#include <linux/udp.h>
 #include <linux/uio.h>
 #include <linux/vmalloc.h>
 
@@ -31,6 +34,7 @@
 #include <net/netdev_lock.h>
 #include <net/netdev_rx_queue.h>
 #include <net/xdp.h>
+#include <net/xsk_tx_uso.h>
 
 #include "../core/dev.h"
 
@@ -931,7 +935,9 @@ static int xsk_skb_init_misc(struct sk_buff *skb, struct xdp_sock *xs,
 {
 	int err;
 
-	skb_reset_network_header(skb);
+	/* A USO request has set the network header to its IP header. */
+	if (!skb_is_gso(skb))
+		skb_reset_network_header(skb);
 
 	err = xsk_skb_destructor_set_addr(skb, addr);
 	if (unlikely(err))
@@ -971,28 +977,97 @@ static void xsk_drop_skb(struct sk_buff *skb)
 	xs->skb = NULL;
 }
 
+static int xsk_skb_uso(struct sk_buff *skb)
+{
+	struct xsk_tx_uso_info uso = {
+		.metadata.request = {
+			.segment_size = skb_shinfo(skb)->gso_size,
+			.csum_start = skb_transport_offset(skb),
+			.network_offset = skb_network_offset(skb),
+		},
+		.header_len = skb_transport_offset(skb) + sizeof(struct udphdr),
+		.len = skb->len,
+	};
+	int depth, err;
+
+	/* Best effort: a bond or team device can change type while the pool
+	 * is bound, also after this check.
+	 */
+	if (READ_ONCE(skb->dev->type) != ARPHRD_ETHER)
+		return -EINVAL;
+	if (!pskb_may_pull(skb, uso.header_len))
+		return -ENOMEM;
+
+	err = xsk_tx_uso_validate(skb->data, &uso, READ_ONCE(skb->dev->mtu));
+	if (err)
+		return err;
+
+	skb_reset_mac_header(skb);
+	skb->protocol = eth_hdr(skb)->h_proto;
+	/* skb drivers find L3 through the EtherType and VLAN tags. Parse them
+	 * from the end of the Ethernet header, not from network_offset.
+	 */
+	skb->mac_len = ETH_HLEN;
+	if (__vlan_get_protocol(skb, skb->protocol, &depth) != uso.protocol ||
+	    depth != skb_network_offset(skb))
+		return -EINVAL;
+	skb_reset_mac_len(skb);
+	if (uso.gso_segs == 1) {
+		skb_gso_reset(skb);
+		return 0;
+	}
+
+	skb_shinfo(skb)->gso_segs = uso.gso_segs;
+	if (netif_needs_gso(skb, netif_skb_features(skb)))
+		return -EOPNOTSUPP;
+
+	return 0;
+}
+
+/* Return -EOVERFLOW for an invalid USO request, so that the packet is dropped,
+ * and -EINVAL for other invalid metadata, which is returned to user space.
+ */
 static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 			    struct xdp_desc *desc, struct xsk_buff_pool *pool,
 			    u32 hr)
 {
-	struct xsk_tx_metadata *meta = NULL;
-	u16 csum_start, csum_offset;
+	struct xsk_tx_metadata *umeta, meta = {};
 	u64 flags;
 
 	if (unlikely(pool->tx_metadata_len == 0))
 		return -EINVAL;
 
-	meta = buffer - pool->tx_metadata_len;
-	if (unlikely(!xsk_buff_valid_tx_metadata(pool, meta, &flags)))
-		return -EINVAL;
+	/* Read the metadata once, as user space can change it at any time. */
+	umeta = buffer - pool->tx_metadata_len;
+	memcpy(&meta, umeta, min_t(u32, pool->tx_metadata_len, sizeof(meta)));
+	if (unlikely(!xsk_buff_valid_tx_metadata(pool, &meta, &flags)))
+		return flags & XDP_TXMD_FLAGS_USO ? -EOVERFLOW : -EINVAL;
+
+	if (flags & XDP_TXMD_FLAGS_USO) {
+		u16 size = meta.request.segment_size;
+		u16 nhoff = meta.request.network_offset;
+		u16 thoff = meta.request.csum_start;
+
+		if (!xsk_tx_uso_flags_valid(flags) ||
+		    !size || size == GSO_BY_FRAGS ||
+		    nhoff < ETH_HLEN || thoff <= nhoff ||
+		    thoff + sizeof(struct udphdr) > desc->len ||
+		    meta.request.csum_offset != offsetof(struct udphdr, check) ||
+		    hr + thoff >= U16_MAX)
+			return -EOVERFLOW;
+
+		skb_set_network_header(skb, nhoff);
+		skb_set_transport_header(skb, thoff);
+		skb_shinfo(skb)->gso_size = size;
+		skb_shinfo(skb)->gso_type = SKB_GSO_UDP_L4;
+	}
 
 	if (flags & XDP_TXMD_FLAGS_CHECKSUM) {
-		csum_start = READ_ONCE(meta->request.csum_start);
-		csum_offset = READ_ONCE(meta->request.csum_offset);
+		u16 csum_start = meta.request.csum_start;
+		u16 csum_offset = meta.request.csum_offset;
 
-		if (unlikely(csum_start + csum_offset +
-			     sizeof(__sum16) > desc->len ||
-			     hr + csum_start >= U16_MAX))
+		if (unlikely(csum_start + csum_offset + sizeof(__sum16) >
+			     desc->len || hr + csum_start >= U16_MAX))
 			return -EINVAL;
 
 		skb->csum_start = hr + csum_start;
@@ -1001,10 +1076,10 @@ static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 	}
 
 	if (flags & XDP_TXMD_FLAGS_LAUNCH_TIME)
-		skb->skb_mstamp_ns = READ_ONCE(meta->request.launch_time);
+		skb->skb_mstamp_ns = meta.request.launch_time;
 	if (!(flags & XDP_TXMD_FLAGS_TIMESTAMP))
-		meta = NULL;
-	xsk_tx_metadata_to_compl(meta, &skb_shinfo(skb)->xsk_meta);
+		umeta = NULL;
+	xsk_tx_metadata_to_compl(umeta, &skb_shinfo(skb)->xsk_meta);
 
 	return 0;
 }
@@ -1094,6 +1169,10 @@ static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
 	return skb;
 }
 
+/* On -EOVERFLOW, the packet was dropped and its descriptors were consumed and
+ * completed as invalid. Other errors leave the descriptor on the Tx ring for
+ * the application to retry.
+ */
 static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 				     struct xdp_desc *desc)
 {
@@ -1182,13 +1261,17 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 	if (skb && !xs->skb)
 		kfree_skb(skb);
 
+	/* Too many descriptors and invalid USO requests drop the packet. Only
+	 * the latter can fail on the first descriptor, which is completed
+	 * here. Other errors are returned so that the application can retry.
+	 */
 	if (err == -EOVERFLOW) {
 		if (xs->skb) {
 			/* Drop the packet */
 			xsk_inc_num_desc(xs->skb);
 			xsk_drop_skb(xs->skb);
 		} else {
-			xsk_cq_cancel_locked(xs->pool, 1);
+			xsk_cq_submit_addr_single_locked(xs->pool, desc);
 			xs->tx->invalid_descs++;
 		}
 		xskq_cons_release(xs->tx);
@@ -1265,6 +1348,28 @@ static int __xsk_generic_xmit(struct sock *sk)
 			continue;
 		}
 
+		if (skb_shinfo(skb)->gso_type & SKB_GSO_UDP_L4) {
+			err = xsk_skb_uso(skb);
+			/* Descriptors already released to user space may be
+			 * reused, so the packet can only be put back if none
+			 * of them has been released. Otherwise it is dropped.
+			 */
+			if (err == -ENOMEM &&
+			    xskq_cons_nb_unreleased(xs->tx) >=
+			    xsk_get_num_desc(skb)) {
+				/* Tell user-space to retry the send */
+				xskq_cons_cancel_n(xs->tx, xsk_get_num_desc(skb));
+				xsk_consume_skb(skb);
+				err = -EAGAIN;
+				goto out;
+			}
+			if (err) {
+				xsk_drop_skb(skb);
+				err = 0;
+				continue;
+			}
+		}
+
 		err = xsk_skb_sw_csum(skb, xs->pool);
 		if (unlikely(err)) {
 			xsk_drop_skb(skb);
diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index 5ec092f7cb6f..b0dd5a5cd19b 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 
+#include <linux/if_arp.h>
 #include <linux/netdevice.h>
 #include <net/netdev_lock.h>
 #include <net/xsk_buff_pool.h>
@@ -192,6 +193,11 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
 	err = xsk_reg_pool_at_qid(netdev, pool, queue_id);
 	if (err)
 		return err;
+	pool->tx_uso_supported = !pool->tx_sw_csum &&
+				 netdev->type == ARPHRD_ETHER &&
+				 pool->tx_metadata_len >=
+				 offsetofend(struct xsk_tx_metadata,
+					     request.network_offset);
 
 	if (mbuf)
 		pool->umem->flags |= XDP_UMEM_SG_FLAG;
@@ -260,6 +266,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
 		goto err_unreg_xsk;
 	}
 	pool->umem->zc = true;
+	pool->tx_uso_supported = false;
 	pool->xdp_zc_max_segs = netdev->xdp_zc_max_segs;
 	return 0;
 
diff --git a/net/xdp/xsk_queue.h b/net/xdp/xsk_queue.h
index 1bc42c8902f4..9c7127810c7b 100644
--- a/net/xdp/xsk_queue.h
+++ b/net/xdp/xsk_queue.h
@@ -390,6 +390,12 @@ static inline void xskq_cons_release(struct xsk_queue *q)
 	q->cached_cons++;
 }
 
+/* Entries consumed locally but not yet released to the producer. */
+static inline u32 xskq_cons_nb_unreleased(struct xsk_queue *q)
+{
+	return q->cached_cons - READ_ONCE(q->ring->consumer);
+}
+
 static inline void xskq_cons_cancel_n(struct xsk_queue *q, u32 cnt)
 {
 	q->cached_cons -= cnt;
diff --git a/net/xdp/xsk_tx_uso.c b/net/xdp/xsk_tx_uso.c
new file mode 100644
index 000000000000..d64c40e93e53
--- /dev/null
+++ b/net/xdp/xsk_tx_uso.c
@@ -0,0 +1,79 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <net/ip.h>
+#include <net/ipv6.h>
+#include <net/udp.h>
+#include <net/xsk_tx_uso.h>
+
+/**
+ * xsk_tx_uso_validate - validate a kernel-owned plain UDP header
+ * @header: kernel-owned buffer containing at least uso->header_len bytes
+ * @uso: packet length and metadata offsets; receives protocol and segment count
+ * @mtu: maximum output IP packet length
+ *
+ * The link-layer header is not parsed. The IP header starts at network_offset
+ * and its version selects IPv4 or IPv6. The caller must provide a nonzero
+ * segment_size other than GSO_BY_FRAGS and header_len equal to transport_offset
+ * plus the UDP header size.
+ *
+ * Return: zero on success or a negative error code.
+ */
+int xsk_tx_uso_validate(const void *header, struct xsk_tx_uso_info *uso,
+			u32 mtu)
+{
+	const struct xsk_tx_metadata *meta = &uso->metadata;
+	u32 nhoff = meta->request.network_offset;
+	u32 thoff = meta->request.csum_start;
+	u32 udp_len, payload_len, network_len;
+	const struct udphdr *uh;
+	__be16 protocol;
+
+	if (nhoff < ETH_HLEN || thoff <= nhoff || uso->header_len < thoff ||
+	    uso->len < uso->header_len)
+		return -EINVAL;
+
+	/* The UDP lengths only depend on the offsets, so check them first. */
+	udp_len = uso->len - thoff;
+	uh = header + thoff;
+	if (udp_len > U16_MAX || ntohs(uh->len) != udp_len)
+		return -EINVAL;
+
+	network_len = uso->len - nhoff;
+	switch (((const struct iphdr *)(header + nhoff))->version) {
+	case 4: {
+		const struct iphdr *iph = header + nhoff;
+
+		if (thoff - nhoff < sizeof(*iph) ||
+		    iph->ihl < 5 || iph->ihl * 4 != thoff - nhoff ||
+		    ip_is_fragment(iph) ||
+		    ntohs(iph->tot_len) != network_len)
+			return -EINVAL;
+		protocol = htons(ETH_P_IP);
+		uso->l4_protocol = iph->protocol;
+		break;
+	}
+	case 6: {
+		const struct ipv6hdr *ip6h = header + nhoff;
+
+		if (thoff - nhoff != sizeof(*ip6h) ||
+		    ntohs(ip6h->payload_len) != network_len - sizeof(*ip6h))
+			return -EINVAL;
+		protocol = htons(ETH_P_IPV6);
+		uso->l4_protocol = ip6h->nexthdr;
+		break;
+	}
+	default:
+		return -EPROTONOSUPPORT;
+	}
+	uso->protocol = protocol;
+	if (uso->l4_protocol != IPPROTO_UDP)
+		return -EINVAL;
+	payload_len = udp_len - sizeof(*uh);
+	if (payload_len > meta->request.segment_size * UDP_MAX_SEGMENTS ||
+	    uso->header_len - nhoff +
+	    min_t(u32, payload_len, meta->request.segment_size) > mtu)
+		return -EINVAL;
+
+	uso->gso_segs = max_t(u32, 1, DIV_ROUND_UP(payload_len,
+						   meta->request.segment_size));
+	return 0;
+}
diff --git a/tools/include/uapi/linux/if_xdp.h b/tools/include/uapi/linux/if_xdp.h
index 50d67df78911..cb0fbcff8d04 100644
--- a/tools/include/uapi/linux/if_xdp.h
+++ b/tools/include/uapi/linux/if_xdp.h
@@ -134,6 +134,12 @@ struct xdp_options {
  */
 #define XDP_TXMD_FLAGS_LAUNCH_TIME		(1 << 2)
 
+/* Request UDP segmentation offload in XDP_COPY mode. Requires CHECKSUM.
+ * Segment size and IP header offset are in request.
+ * With LAUNCH_TIME, scheduling applies to the start of the segmented packet.
+ */
+#define XDP_TXMD_FLAGS_USO			(1 << 3)
+
 /* AF_XDP offloads request. 'request' union member is consumed by the driver
  * when the packet is being transmitted. 'completion' union member is
  * filled by the driver when the transmit completion arrives.
@@ -149,7 +155,12 @@ struct xsk_tx_metadata {
 			__u16 csum_start;
 			/* Offset from csum_start where checksum should be stored. */
 			__u16 csum_offset;
-			__u32 reserved;
+
+			/* Segmentation offload: XDP_TXMD_FLAGS_USO */
+			/* L4 payload bytes per output segment. */
+			__u16 segment_size;
+			/* L3 header offset from desc->addr. */
+			__u16 network_offset;
 
 			/* XDP_TXMD_FLAGS_LAUNCH_TIME */
 			/* Launch time in nanosecond against the PTP HW Clock */
-- 
2.38.1

