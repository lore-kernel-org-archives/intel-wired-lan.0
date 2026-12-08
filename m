Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 663EB606A33A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 12:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=zWzDeJol;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WjTIkDxr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 41484405CD;
	Tue,  8 Dec 2026 12:10:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zwU8-AAxqEOp; Tue,  8 Dec 2026 12:10:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7454F405B4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796731826;
	b=OWDbAc2wKUVbLiplflCVKsgb+t/YowJQDD9n2susTIwkDvZAAh90MrxBL+xbm3ObUAQ4
	 B1EA8pkG8capZZHIWgt0sPFws33QVZCvVY7jc0aznj1UoclqRGY7bE02Q4Mut/rFkoPtg
	 ET3BFknkBSgj6SpFeOyVYAIfqpRnY4jnTc70I+MFy8zEsVNl/BeB18ThaGH1KJupxW8zX
	 Qz8qPMZLeikrctX5NgKu80JwxlDONxrCQf8GiZbSSQ+4016EAW7DcBIeZz3+FB4QBqfzy
	 qtmqPNtdxDjedwu41/z0+7COH90PsiWJSeA2DDav5t6ESQu19npErrpK+scOGasqjvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731826;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=V2nI2XY1a/nU77xIiJe6Pd6GrLjcU0efxRyxhi4Sy2s=;
	b=FBVB5td0PtWZBWBvFEItpHEOYKIEGVcJDKyBwqnNOz6AQCseOqKlSEr4wPjNfHMlh+do
	 h5mrjY/zo0yvvTnPr+D9cA2j0SBrgB9jf8R4RxMfPCDzzZ75gFvVZHNFbpRg+z+wFwGdI
	 AIeZevDEwOIYkQox57DdL6u6m955DPTcH+z98JYhUIYscc6lzZV2ioVNyrK+5Wxp4g/cw
	 kC+r4ioXgJwAiBlybC+9l4hZjCWvByB4gD22BY5/PlQyz9lCihvyC8hfp4rNb7QPdrZpr
	 WBYeXptz/8chIGYpN0Klzvso9aVf2D/Hotpw8ptJ7yzOYqKj/4TJQrkpAebFuNFp8IA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796731826;
	bh=V2nI2XY1a/nU77xIiJe6Pd6GrLjcU0efxRyxhi4Sy2s=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=zWzDeJol6EKaokPVQqzoPHkmtua0THHIwAR/M3bkyWq1pn7pkyXNQX/aANavdg358
	 aYdEQsWaAmYJpdo2My08132aQlTC0p9g4IxZTQjEJQja2YNG9FaxGrQvfxXAWPBvMz
	 pl7lQ/QT8oNF1+1y7kLsmMVR5gs1Rsl2tjfI4+rlHQB4mVA7OBecdVZ2ZZPuPBVIl0
	 lw/08K1FUfqo4pRQSB7ERsT8BgOyhLiMh2ih1/rCej9iRgybjUG1AJT2pMqmZ9YOuB
	 lA1XugrN3xW9s3dia+2cZN+x5P7++CXrdycT3BQ8DAHbCcsc3FUuJXUYIgQreDkp6E
	 g4lKOKxYK/z8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7454F405B4;
	Tue,  8 Dec 2026 12:10:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E64E36A
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 10AE6400E5
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1BczyeM9ig_7 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 12:10:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 98863400AD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.19;
 helo=mgamail.intel.com; envelope-from=magnus.karlsson@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=WjTIkDxr
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 98863400AD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731824; x=1828267824;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=V2nI2XY1a/nU77xIiJe6Pd6GrLjcU0efxRyxhi4Sy2s=;
 b=WjTIkDxrfXSQKWU7cKjuaQVOYFtRZznotRbDeMY8DQhTx4WVaIgh+MXj
 nnlW4E9i4k4/BbP3I+YN00uJufKvAtFXv9lrerWgdLVT9ztyn+BQPDV6w
 Km3JK54Os1+OcbFzJU5+obssU4xTpg6VQmb5diHJWZIETP3GodQyRqVqU
 2+aOR08tVcoowjNBcc95tXcA2RGjXz4S+BJ04bVZuv9IPOVBOi9aJTcHW
 h0bf05XkLVeuJlpk7sdEAqOjElVdOKsoZgWSSROyPIhWLYkFLHJA80oWb
 foCqBojtNaPD9SVqBF8wR1DLBVdkmB/avbmd2Yd+Mvx85jfERuMBbe0BX A==;
X-CSE-ConnectionGUID: WipHJIQgQouEfaAZ5YI9ag==
X-CSE-MsgGUID: /lv6XeBnSo6HEmOMTqWNhQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5692939"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5692939"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:10:22 -0800
X-CSE-ConnectionGUID: efnolecZQAS2nksOJqZp8A==
X-CSE-MsgGUID: 309+z9xcR7qsqPwg4Z3DhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14837366"
Received: from boxer.igk.intel.com ([10.102.20.173])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 04:10:18 -0800
From: Magnus Karlsson <magnus.karlsson@intel.com>
To: netdev@vger.kernel.org, magnus.karlsson@intel.com,
 magnus.karlsson@gmail.com, maciej.fijalkowski@intel.com, sdf@fomichev.me,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, bjorn@kernel.org,
 kerneljasonxing@gmail.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Subject: [PATCH net-next v2 00/11] xsk: ice: USO support for AF_XDP
Date: Tue,  8 Dec 2026 13:09:48 +0100
Message-Id: <20261208120959.1194255-1-magnus.karlsson@intel.com>
X-Mailer: git-send-email 2.38.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds UDP Segmentation Offload (USO) to AF_XDP. An
application submits one Ethernet frame holding a single IP and UDP
header followed by the aggregate UDP payload, and the device emits a
train of MTU-sized UDP datagrams. Patch 1 implements it for copy mode
(the skb path), and patch 2 adds the xsk core support for zero-copy
drivers. Patch 3 is an ice preparation that adds Tx descriptor
builders, and patch 4 implements USO for zero-copy mode in the ice
driver. Patches 5-11 add USO test cases to the AF_XDP selftests in
selftests/net/lib/xsk, run by drivers/net/xsk.py.

AF_XDP never segments these packets itself: a request is rejected
unless the device offers USO. For the ice zero-copy path, the
segmentation is done in HW. In copy mode, the packet is passed
unsegmented to the bound device's driver, and as with UDP_SEGMENT
sockets, how the driver carries out the segmentation is up to it.
Stacked devices (VLAN, bonding, macvlan) forward the packet to a lower
device that may segment it in SW.

The design extends the existing Tx metadata support in AF_XDP. One new
flag, XDP_TXMD_FLAGS_USO, is added, and the reserved u32 in the
request part of struct xsk_tx_metadata is split into two u16 fields
called segment_size and network_offset. They are not specific to UDP,
so a later addition such as TCP segmentation offload could reuse them
with a flag of its own. Zero-copy support is advertised through the
new tx-uso-zc netdev XSK feature.

network_offset is part of the uAPI because csum_start only locates L4,
while segmentation also needs the start of L3: the device rewrites the
IP header of every datagram and needs the L2 and L3 lengths, and on
the skb path it becomes the network header. With it, the kernel does
not need to understand the link layer, and the fields can be reused
later. Any future extension for tunnel segmentation would treat
network_offset as the outer L3 offset and csum_start as the inner L4
offset, adding only the outer L4 and inner L3 offsets.

To request USO, bind the socket in XDP_COPY mode, or in XDP_ZEROCOPY
mode on a driver advertising tx-uso-zc, and set XDP_TXMD_FLAGS_USO |
XDP_TXMD_FLAGS_CHECKSUM in the Tx metadata. Reserve at least 16 bytes
of metadata and set XDP_TX_METADATA on the first descriptor of the
packet.

Submit an Ethernet frame containing one IP header, one UDP header, and
the aggregate UDP payload. Set network_offset to the IP header offset,
csum_start to the UDP header offset, and csum_offset to the UDP
checksum field offset (6 bytes). Header offsets are measured from the
first descriptor's packet-data address, excluding metadata. Set
segment_size to the number of UDP payload bytes per output datagram,
excluding headers; the last datagram may of course be shorter.

USO is only available on Ethernet devices. IPv4 headers may carry
options but must not be fragmented. In IPv6, the UDP header must
directly follow the fixed header; extension headers are not supported.

The IP and UDP lengths must describe the aggregate packet. Initialize
the UDP checksum field with the partial pseudoheader checksum seed for
that packet. The device generates the per-datagram lengths and UDP
checksums and, for IPv4 segmentation, the IP header checksums. You must
supply a valid IPv4 header checksum as well, since a request that fits
in one datagram uses ordinary checksum offload without segmentation.

All headers through UDP must be in the first buffer. Multi-buffer
packets use XDP_USE_SG and XDP_PKT_CONTD, with metadata only on the
first descriptor. Each output IP packet must fit the device MTU, and
requests remain subject to the device's segmentation limits. Query
tx-udp-segmentation through ethtool to check whether skb UDP
segmentation offload is enabled.

USO cannot be combined with XDP_UMEM_TX_SW_CSUM or
XDP_TXMD_FLAGS_TIMESTAMP. Launch time can be combined with USO in copy
mode, but not in zero-copy mode as that has not been implemented on
ice or tested on any other device for that matter.

A USO request that is rejected is dropped: its buffers are completed
and counted in tx_invalid_descs. This is the only indication of the
failure, whatever its cause: invalid metadata or headers, the MTU,
segmentation limits, or a device without the offload. Errors in other
Tx metadata keep failing sendmsg() in copy mode, so the behaviour for
existing non-USO users is unchanged. Zero-copy drivers without
tx-uso-zc do not drop USO requests; they ignore the Tx metadata and
send the frame unsegmented and without offloads. ice behaves the same
way when it has fewer XDP Tx rings than CPUs, as queues then share XDP
Tx rings. This can be supported in a follow up patch series as it
would require quite some changes to the driver. Note that tx-uso-zc is
still reported in this case, since it is a static driver capability.

In both modes, requests that produce more than one datagram need
tx-udp-segmentation to be enabled; tx-uso-zc only reports driver
capability. In zero-copy mode, a packet may use at most
xdp-zc-max-segs descriptors, and ice specifically allows at most eight
buffers per output datagram, counting the copied header.

The header validator works on a raw header copy instead of an skb, so
that it can be shared by the skb and zero-copy paths. It lives in
net/xdp/xsk_tx_uso.c and include/net/xsk_tx_uso.h. In zero-copy mode,
ice copies the headers into kernel-owned memory before validating them
and handing them to the NIC, while the payload stays in the UMEM. I
tried finding an existing packet header validator that works on raw
buffers that could be reused, but I could not find one. Therefore this
small validator was added.

The USO tests are added to xskxceiver, which drivers/net/xsk.py runs
between the NIC under test and a remote host. Patches 5-9 prepare
xskxceiver. Patch 10 adds the USO and USO_MULTI_BUFF cases, which send
single and multi-buffer requests and check each segment that they
arrive as, and patch 11 adds USO_INV_REQUESTS, which checks that
invalid requests are dropped and counted in tx_invalid_descs. On a
NIC, each case runs with the local endpoint sending in zero-copy and
in copy mode. Over veth, the cases are expected failures, as veth does
not segment packets.

The tables below show the UDP packet rate achieved by a single socket
on my rather old 2.1 GHz Cascade Lake server with PCIe3, relative to
no offloads at 1472 bytes. Each request carries a UDP payload that is
segmented into 1472-byte datagrams, either in user space (no offloads,
so UDP checksum is also performed in SW using the kernel's
csum_partial() algorithm) or by the NIC (USO). The application and the
queue's interrupt are pinned to the same core, and the socket is
driven by preferred busy polling with napi_defer_hard_irqs=100 and
gro_flush_timeout=2000000, so there are virtually no device
interrupts. Each table's performance numbers are normalized to the
performance for 1472 byte packets with no offloads in that table.

SKB mode - write all packet data for each packet

+---------------+-------------+---------------+
| Payload bytes | No offloads | USO + HW csum |
+---------------+-------------+---------------+
|          1472 |       +0.0% |        +84.2% |
|          4416 |       +1.0% |       +189.6% |
|          7360 |       +1.8% |       +285.8% |
|         10304 |       +1.5% |       +301.0% |
|         13248 |       +1.9% |       +316.4% |
|         16192 |       +2.1% |       +339.5% |
+---------------+-------------+---------------+

SKB mode - write only headers for each packet

+---------------+-------------+---------------+
| Payload bytes | No offloads | USO + HW csum |
+---------------+-------------+---------------+
|          1472 |       +0.0% |        +85.9% |
|          4416 |       +1.7% |       +210.9% |
|          7360 |       +1.6% |       +342.1% |
|         10304 |       +1.6% |       +367.0% |
|         13248 |       +2.6% |       +390.2% |
|         16192 |       -1.5% |       +439.5% |
+---------------+-------------+---------------+

ZC mode - write all packet data for each packet

+---------------+-------------+---------------+
| Payload bytes | No offloads | USO + HW csum |
+---------------+-------------+---------------+
|          1472 |       +0.0% |       +184.6% |
|          4416 |       +2.8% |       +274.7% |
|          7360 |       +2.7% |       +326.7% |
|         10304 |       +2.7% |       +319.7% |
|         13248 |       +2.8% |       +328.8% |
|         16192 |       +1.9% |       +338.2% |
+---------------+-------------+---------------+

ZC mode - write only headers for each packet

+---------------+-------------+---------------+
| Payload bytes | No offloads | USO + HW csum |
+---------------+-------------+---------------+
|          1472 |       +0.0% |       +160.2% |
|          4416 |       +2.2% |       +253.9% |
|          7360 |       +2.7% |       +290.8% |
|         10304 |       +3.9% |       +303.5% |
|         13248 |       +4.4% |       +307.9% |
|         16192 |       +1.2% |       +314.2% |
+---------------+-------------+---------------+

At 1472 bytes the request fits in one datagram, so USO is not
segmenting anything and the gain comes from the checksum offload
alone. As soon as multiple UDP packets have to be produced on the
wire, USO becomes really beneficial.

For the zero-copy tests, my system seems to bottleneck at around 50
Gbps (about 4 Mpps) with 7K payloads or above. The board only has x8
lanes of PCIe3, though the slot is x16. In any case, there is a
benefit to USO even on this system.

Patch series:
1: Implements USO for skb path
2: Adds xsk core support for USO in zero-copy drivers
3: Adds Tx descriptor builders and a header length check to ice
4: Implements USO for ice zero-copy driver
5: selftests: xsk: let a received packet start inside the sent payload
6: selftests: xsk: pace the TX endpoint by received packets
7: selftests: xsk: send packets with Tx metadata
8: selftests: xsk: check the headers of received packets
9: selftests: drv-net: let xsk cases also run with a copy-mode sender
10: selftests: xsk: add USO cases
11: selftests: xsk: add a case of invalid USO requests

v1 -> v2:
- v1: https://lore.kernel.org/netdev/20261119165340.1071525-1-magnus.karlsson@intel.com/
- Return explicit errors in xsk_skb_metadata() instead of mapping them
  to -EOVERFLOW at a common label (Maciej, Björn)
- Copy the Tx metadata once in copy mode instead of reading each field
  with READ_ONCE() (Björn)
- Rename gso_size to segment_size and make the field comments protocol
  neutral, so that a later TCP segmentation offload can reuse the
  fields with a flag of its own (Stan)
- Move the xsk core support for zero-copy drivers into its own patch
  (Maciej, Björn)
- Rename ice_xsk_uso_fits() to ice_xsk_uso_hw_limits_ok() so that it
  is not confused with ice_xsk_uso_ring_fits() (Maciej)
- Remove the draining of partial packets from ice, as the core now only
  hands whole packets to the driver (Maciej)
- Rename packets to pkts (Maciej)
- Read the Tx ring consumer with READ_ONCE() in
  xskq_cons_nb_unreleased() (Maciej)
- Check the UDP lengths before the IP header in the validator (Maciej)
- Dropped the KUnit tests
- Reject zero-copy USO requests beyond the device GSO limits
  (gso_max_segs, gso_max_size, gso_ipv4_max_size), as copy mode
  already does (sashiko)
- Document the calling context and the best-effort socket attribution of
  xsk_tx_invalid_descs() (sashiko)
- Only accept USO requests on pools whose Tx metadata area can carry
  them, so that ice keeps the batched fast path for other pools
  (sashiko)
- Replace the selftests/net/xsk_uso test with USO cases in xskxceiver,
  so that drivers/net/xsk.py runs them on hardware.
- Do not reset the network header of a USO skb in copy mode, as
  commit ef7bf0628915 ("xsk: set network header on skb at generic
  transmit") does for all skbs after the USO request has set it
- Keep the batched fast path in ice for batches without Tx metadata,
  also on pools that can carry USO requests (sashiko)
- Do not advertise tx-uso-zc on ice subfunctions, which have a single
  XDP Tx ring, and check for XDP rings rather than an XDP program when
  binding a socket in ice (sashiko)
- Add Maciej's Reviewed-by to patches 1 and 3

Magnus Karlsson (11):
  xsk: add USO support for skb path
  xsk: add USO support for zero-copy drivers
  ice: add Tx descriptor builders and header length check
  ice: add USO support for AF_XDP zero-copy
  selftests: xsk: let a received packet start inside the sent payload
  selftests: xsk: pace the TX endpoint by received packets
  selftests: xsk: send packets with Tx metadata
  selftests: xsk: check the headers of received packets
  selftests: drv-net: let xsk cases also run with a copy-mode sender
  selftests: xsk: add USO cases
  selftests: xsk: add a case of invalid USO requests

 Documentation/netlink/specs/netdev.yaml       |   4 +
 Documentation/networking/xsk-tx-metadata.rst  | 135 ++++
 MAINTAINERS                                   |   1 +
 drivers/net/ethernet/intel/ice/ice.h          |  10 +-
 drivers/net/ethernet/intel/ice/ice_ethtool.c  |   2 +
 .../net/ethernet/intel/ice/ice_lan_tx_rx.h    |   1 +
 drivers/net/ethernet/intel/ice/ice_main.c     |  13 +-
 drivers/net/ethernet/intel/ice/ice_txrx.c     |  22 +-
 drivers/net/ethernet/intel/ice/ice_txrx.h     |  21 +-
 drivers/net/ethernet/intel/ice/ice_txrx_lib.h |  48 ++
 drivers/net/ethernet/intel/ice/ice_xsk.c      | 515 +++++++++++-
 drivers/net/ethernet/intel/ice/ice_xsk.h      |  13 +
 include/net/xdp_sock.h                        |   5 +
 include/net/xdp_sock_drv.h                    |  16 +
 include/net/xsk_buff_pool.h                   |   5 +
 include/net/xsk_tx_uso.h                      |  50 ++
 include/uapi/linux/if_xdp.h                   |  14 +-
 include/uapi/linux/netdev.h                   |   3 +
 net/core/netdev-genl.c                        |   2 +
 net/xdp/Makefile                              |   1 +
 net/xdp/xsk.c                                 | 166 +++-
 net/xdp/xsk_buff_pool.c                       |  17 +-
 net/xdp/xsk_queue.h                           |   6 +
 net/xdp/xsk_tx_uso.c                          | 191 +++++
 tools/include/uapi/linux/if_xdp.h             |  14 +-
 tools/include/uapi/linux/netdev.h             |   3 +
 tools/testing/selftests/drivers/net/xsk.py    | 101 ++-
 .../testing/selftests/net/lib/xsk/test_xsk.c  | 755 ++++++++++++++++--
 .../testing/selftests/net/lib/xsk/test_xsk.h  |  42 +-
 .../selftests/net/lib/xsk/xskxceiver.c        |   5 +-
 30 files changed, 2025 insertions(+), 156 deletions(-)
 create mode 100644 include/net/xsk_tx_uso.h
 create mode 100644 net/xdp/xsk_tx_uso.c

-- 
2.38.1

