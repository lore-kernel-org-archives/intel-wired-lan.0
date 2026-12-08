Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35EC5606A338
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 12:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=UiMqY0K8;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E5UEaQiw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 14927405B4;
	Tue,  8 Dec 2026 12:10:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zl_4TN2AtlEv; Tue,  8 Dec 2026 12:10:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 97D04405D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796731832;
	b=rkBUexdHbGqPPKln8Aqj5FxeRxb9knY88vucANAQ9irFe5va0ElbY8YgpvSjUSJHaQeA
	 +sSmB6xPJ5UEjAkD0G1BmYNntK0RtwhI1RZj93IANRIqR7dCE93yxfTecQmMo28Y/al6a
	 Nv4digTy0XagijltJqcmoC1WWnTuhHYdwC+E9Ownu/z8RRWdR/gLB7f6RW11b+N8ad7sf
	 +hCothpPlVnnraUbPryLMl2+RSCGOb/b+4jnztpEUxB8s7OLwzleA57H9LfYmx0E/o3tr
	 j64CIGlA3JDVDgrr/hVlyRPgM9WUgKbuSLiixxvkD2GrE1CnIXVmNVTMl+6SfQFnAEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731832;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=C+f5YzxtY7MPlVmzYv4Fs7T6O/KbpEIOEwXCCjEOy88=;
	b=N9D4C1ozqyDMUPcnuuD5BcA3EfuZ10dfn6xF5Y4F3zu61URwpmgUq73tDnwtqin+P77S
	 LTH4M0QtErJ6nDpusXuxeMot0kP04zCosREo+3hdTPvBCm6TW8PXwtdfl3MwTo4vQtKcp
	 uUzQQ9O1H5qP0DXcE3u6xUFMZ9O1YdUknqvnii4Bx1NVVVLU7cgRTwAQFM0NrB84RpNsj
	 x1kfWfZNWHa863WZMAB9lgWqxAB4hau7ubX2wRNp5p0QuqgZUx3obFFDMPep5oMPOK7i+
	 9oI23bYk6/UHa1nOPbExgoMexPZfRayQJRUAsqMgOU3qAhBTARW6J1M0vavBlU/b2DQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796731832;
	bh=C+f5YzxtY7MPlVmzYv4Fs7T6O/KbpEIOEwXCCjEOy88=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UiMqY0K8lIDKzQYqbHgZB/6SP1PWpR7PjKVl0izFjtVDvBbH1fxIxiZqjCY1Qjsny
	 K7KWOreB174NUVORY8vCpQd1EqXlApVTt1NGXKMkaGcsP2S2iq3z4n6uBk+rAM22oy
	 Ktj4+AygUkAO3IfbrVqBglnrIlOBRUDS86/yGfM/QTVLl2vamfIiwvAdCLeqeoszLW
	 JYX8HhKj+VUnrOgokjk6wQKTLzTG/NOTIxGjeyTU3n/cQFf6glJKi2komnEpx3Y2Te
	 npLDI0AdYB7SHezf4eao0SMxzNNy3OHg/bJsXKySrAyuW2awVGIuQXDeXNtYUtz8oL
	 1VNJeu5aFCY4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 97D04405D7;
	Tue,  8 Dec 2026 12:10:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C4E2F1C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B705E400E5
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0P_AVc7CCdO3 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 12:10:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3E6E9400AD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.19;
 helo=mgamail.intel.com; envelope-from=magnus.karlsson@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=E5UEaQiw
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3E6E9400AD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731831; x=1828267831;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=C+f5YzxtY7MPlVmzYv4Fs7T6O/KbpEIOEwXCCjEOy88=;
 b=E5UEaQiwkR/IUYv3HXl0FWwWGHCW2oNk4rkAAdWduXYHvTiZjCdHNe0a
 8nY7081q09kToVKb9WJKh+PH7/I+nVh4Za+hMx4j+kXyX12OYXnS6Gjnw
 F81nWK4cX2ufKB0h4EG6XY4PW/ccOtjyIb8e4jNzMY3dDSAGG0Ofr2JoH
 pyita2hMCWDFDGckxzvDpTl34OFDqUmMQ1eiw2GAvQKMpNoLXEQl9vD0+
 DSVwtP8LAInwflITZMQCctTX2klgJoqDXibx3s5ka3W60L5F9Vo54fXAc
 rcp56pv6AYJObOCFc3gT0uKZUzTqzHdOag8ZMpInThERoWL3vyDFgGJ6D Q==;
X-CSE-ConnectionGUID: whVfmeM4QTqLBH7l1kONlw==
X-CSE-MsgGUID: Mfh5JAY2SQ2PUEUiE9KGDA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5692952"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5692952"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:10:30 -0800
X-CSE-ConnectionGUID: dfa2V3/PTx6n/rGgIHwqnQ==
X-CSE-MsgGUID: boYgEnjUTWak+mB72PBYGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14837401"
Received: from boxer.igk.intel.com ([10.102.20.173])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 04:10:26 -0800
From: Magnus Karlsson <magnus.karlsson@intel.com>
To: netdev@vger.kernel.org, magnus.karlsson@intel.com,
 magnus.karlsson@gmail.com, maciej.fijalkowski@intel.com, sdf@fomichev.me,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, bjorn@kernel.org,
 kerneljasonxing@gmail.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Subject: [PATCH net-next v2 02/11] xsk: add USO support for zero-copy drivers
Date: Tue,  8 Dec 2026 13:09:50 +0100
Message-Id: <20261208120959.1194255-3-magnus.karlsson@intel.com>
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

Let zero-copy drivers offer the UDP Segmentation Offload (USO) that the
previous patch added for copy mode. Drivers advertise support with
tmo_supports_uso in their xsk_tx_metadata_ops, which is reported to
user space as the new tx-uso-zc netdev XSK feature. A pool bound in
zero-copy mode keeps tx_uso_supported only on such drivers. Drivers
without tmo_supports_uso keep handling a USO request as invalid
metadata, so xsk_tx_metadata_request() ignores the packet's metadata, as
before.

The core exports xsk_tx_uso_validate() from the previous patch and three
new helpers for drivers. xsk_tx_uso_parse() snapshots the Tx metadata of
a packet, copies its header into kernel-owned memory supplied by the
driver and validates it with the validator from the previous patch, so
that user space cannot change the header after it has been validated. As
in copy mode, requests that produce more than one datagram also need
NETIF_F_GSO_UDP_L4 on the device and must be within its GSO limits,
gso_max_segs and gso_max_size or gso_ipv4_max_size, or the request is
dropped. Launch time is not supported
in zero-copy mode. xsk_tx_uso_prepare_headers() prepares the copied
header for hardware segmentation, by clearing the IP length and checksum
fields and removing the aggregate length from the UDP checksum seed.
xsk_tx_invalid_descs() lets a driver count dropped requests in
tx_invalid_descs. With a shared UMEM the owning socket is unknown, so
they are then only counted when a single socket transmits on the pool.

Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>
---
 Documentation/netlink/specs/netdev.yaml      |   4 +
 Documentation/networking/xsk-tx-metadata.rst |  51 +++++++--
 include/net/xdp_sock.h                       |   5 +
 include/net/xdp_sock_drv.h                   |   6 +
 include/net/xsk_buff_pool.h                  |   4 +-
 include/net/xsk_tx_uso.h                     |  20 ++++
 include/uapi/linux/if_xdp.h                  |   5 +-
 include/uapi/linux/netdev.h                  |   3 +
 net/core/netdev-genl.c                       |   2 +
 net/xdp/xsk.c                                |  31 +++++
 net/xdp/xsk_buff_pool.c                      |  12 +-
 net/xdp/xsk_tx_uso.c                         | 112 +++++++++++++++++++
 tools/include/uapi/linux/if_xdp.h            |   5 +-
 tools/include/uapi/linux/netdev.h            |   3 +
 14 files changed, 244 insertions(+), 19 deletions(-)

diff --git a/Documentation/netlink/specs/netdev.yaml b/Documentation/netlink/specs/netdev.yaml
index 0de7f93f0c4c..a19512be1798 100644
--- a/Documentation/netlink/specs/netdev.yaml
+++ b/Documentation/netlink/specs/netdev.yaml
@@ -85,6 +85,10 @@ definitions:
         name: tx-launch-time-fifo
         doc: >-
           Launch time HW offload is supported by the driver.
+      -
+        name: tx-uso-zc
+        doc: >-
+          UDP segmentation HW offload is supported for AF_XDP zero-copy.
   -
     name: queue-type
     type: enum
diff --git a/Documentation/networking/xsk-tx-metadata.rst b/Documentation/networking/xsk-tx-metadata.rst
index 5a002ddbb1af..984618fe8b42 100644
--- a/Documentation/networking/xsk-tx-metadata.rst
+++ b/Documentation/networking/xsk-tx-metadata.rst
@@ -80,7 +80,8 @@ UDP Segmentation
 ================
 
 To request UDP segmentation offload (USO), bind the socket in
-``XDP_COPY`` mode and set ``XDP_TXMD_FLAGS_USO | XDP_TXMD_FLAGS_CHECKSUM``
+``XDP_COPY`` mode, or ``XDP_ZEROCOPY`` mode on a supporting driver, and set
+``XDP_TXMD_FLAGS_USO | XDP_TXMD_FLAGS_CHECKSUM``
 in the Tx metadata. Reserve at least 16 bytes of metadata and set
 ``XDP_TX_METADATA`` on the first descriptor of the packet.
 
@@ -130,19 +131,39 @@ A USO request that is rejected is dropped: its buffers are returned
 through the completion ring and counted in the socket's ``tx_invalid_descs``
 statistic. This is the only indication of the failure, whatever its cause:
 invalid metadata or headers, the MTU, segmentation limits, or a device
-without the offload. A request that cannot be processed for lack of memory
-is instead left on the Tx ring, and ``sendmsg()`` fails with ``EAGAIN``,
-unless part of a multi-buffer request was already released to user space;
-it is then dropped. Errors in other Tx metadata also fail ``sendmsg()`` and
-leave the descriptor on the Tx ring.
+without the offload. In zero-copy mode, dropped requests are only counted
+when a single socket transmits on the device queue. With a shared UMEM,
+they are not counted if several sockets transmit on the same queue, and
+may be counted against the wrong socket if one of them is closed or bound
+while the request is processed. In copy mode, a request that
+cannot be processed for lack of memory is instead left on the Tx ring, and
+``sendmsg()`` fails with ``EAGAIN``, unless part of a multi-buffer request
+was already released to user space; it is then dropped. Errors in other Tx
+metadata also fail ``sendmsg()`` and leave the descriptor on the Tx ring.
 
 USO cannot be combined with ``XDP_UMEM_TX_SW_CSUM`` or
 ``XDP_TXMD_FLAGS_TIMESTAMP``.
 
-USO is not supported in ``XDP_ZEROCOPY`` mode. Zero-copy drivers ignore the
-Tx metadata of a USO request, as they do for any invalid Tx metadata, and
-send the frame unsegmented and without offloads. The request is then not
-dropped or counted in ``tx_invalid_descs``.
+For zero-copy mode, query ``tx-uso-zc`` through the netdev netlink interface
+before submitting requests. Supporting drivers copy headers into
+kernel-owned memory for validation and hardware preparation while leaving
+payload bytes in UMEM. The link-layer header before
+``request.network_offset`` is not checked against the IP header and is sent
+as is. Completion returns each submitted buffer address once, regardless of
+the number of generated datagrams. Zero-copy drivers without ``tx-uso-zc``
+do not drop USO requests; they ignore the Tx metadata, as they do for any
+invalid Tx metadata, and send the frame unsegmented and without offloads.
+The request is then not counted in ``tx_invalid_descs``.
+
+In both modes, requests that produce more than one datagram also need
+``tx-udp-segmentation`` to be enabled on the device. In zero-copy mode, a
+packet may use at most ``xdp-zc-max-segs`` descriptors, as reported through
+the netdev netlink interface, and the headers through UDP may be at most
+256 bytes long. Drivers may have further limits.
+
+A request that exceeds the device's GSO limits, ``gso_max_segs`` and
+``gso_max_size`` or ``gso_ipv4_max_size`` as set with ``ip link``, is
+dropped in both modes, as AF_XDP does not segment packets itself.
 
 Launch Time
 ===========
@@ -206,7 +227,8 @@ USO with launch time
 
 Add ``XDP_TXMD_FLAGS_LAUNCH_TIME`` to the USO and checksum flags and set
 ``request.launch_time`` to schedule the segmented packet. This combination
-requires at least 24 bytes of Tx metadata.
+requires at least 24 bytes of Tx metadata and is only supported in copy
+mode; zero-copy mode rejects it.
 
 The launch time applies to the start of the segmented packet: the first
 output UDP datagram is scheduled, and subsequent datagrams follow according
@@ -237,6 +259,13 @@ Query the ``xsk-features`` attribute in
 - ``tx-timestamp``: device supports ``XDP_TXMD_FLAGS_TIMESTAMP``
 - ``tx-checksum``: device supports ``XDP_TXMD_FLAGS_CHECKSUM``
 - ``tx-launch-time-fifo``: device supports ``XDP_TXMD_FLAGS_LAUNCH_TIME``
+- ``tx-uso-zc``: driver supports ``XDP_TXMD_FLAGS_USO`` in zero-copy mode
+
+``tx-uso-zc`` reports driver capability. In both modes, segmentation is
+also switched by the device's ``tx-udp-segmentation`` feature, subject to
+the limits described in the UDP Segmentation section. A driver may also be
+unable to offer USO in some configurations and then ignores USO requests,
+as drivers without ``tx-uso-zc`` do.
 
 See ``tools/net/ynl/samples/netdev.c`` on how to query this information.
 
diff --git a/include/net/xdp_sock.h b/include/net/xdp_sock.h
index 6e70b320b399..7b9f449c275a 100644
--- a/include/net/xdp_sock.h
+++ b/include/net/xdp_sock.h
@@ -113,12 +113,17 @@ struct xdp_sock {
  *     Called when AF_XDP frame requested launch time HW offload support.
  *     launch_time indicates the PTP time at which the device can schedule the
  *     packet for transmission.
+ *
+ * bool tmo_supports_uso
+ *     The driver handles USO using a kernel-owned header snapshot rather than
+ *     the optional metadata callback dispatcher.
  */
 struct xsk_tx_metadata_ops {
 	void	(*tmo_request_timestamp)(void *priv);
 	u64	(*tmo_fill_timestamp)(void *priv);
 	void	(*tmo_request_checksum)(u16 csum_start, u16 csum_offset, void *priv);
 	void	(*tmo_request_launch_time)(u64 launch_time, void *priv);
+	bool	tmo_supports_uso;
 };
 
 #ifdef CONFIG_XDP_SOCKETS
diff --git a/include/net/xdp_sock_drv.h b/include/net/xdp_sock_drv.h
index 3625903241e6..26998069ceec 100644
--- a/include/net/xdp_sock_drv.h
+++ b/include/net/xdp_sock_drv.h
@@ -28,6 +28,7 @@ void xsk_tx_completed(struct xsk_buff_pool *pool, u32 nb_entries);
 bool xsk_tx_peek_desc(struct xsk_buff_pool *pool, struct xdp_desc *desc);
 u32 xsk_tx_peek_release_desc_batch(struct xsk_buff_pool *pool, u32 max);
 void xsk_tx_release(struct xsk_buff_pool *pool);
+void xsk_tx_invalid_descs(struct xsk_buff_pool *pool, u32 nb_descs);
 struct xsk_buff_pool *xsk_get_pool_from_qid(struct net_device *dev,
 					    u16 queue_id);
 void xsk_set_rx_need_wakeup(struct xsk_buff_pool *pool);
@@ -385,6 +386,11 @@ static inline void xsk_tx_release(struct xsk_buff_pool *pool)
 {
 }
 
+static inline void xsk_tx_invalid_descs(struct xsk_buff_pool *pool,
+					u32 nb_descs)
+{
+}
+
 static inline struct xsk_buff_pool *
 xsk_get_pool_from_qid(struct net_device *dev, u16 queue_id)
 {
diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 5a80229a6954..604d8218f7c8 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -90,8 +90,8 @@ struct xsk_buff_pool {
 	bool unaligned;
 	bool tx_sw_csum;
 	/* USO requests accepted: Tx metadata large enough for a USO request,
-	 * Ethernet device without SW checksum, and copy mode. Set when the
-	 * pool is bound.
+	 * Ethernet device without SW checksum, and driver support in zero-copy
+	 * mode. Set when the pool is bound.
 	 */
 	bool tx_uso_supported;
 	void *addrs;
diff --git a/include/net/xsk_tx_uso.h b/include/net/xsk_tx_uso.h
index f23384077712..99c7ef631f59 100644
--- a/include/net/xsk_tx_uso.h
+++ b/include/net/xsk_tx_uso.h
@@ -6,6 +6,8 @@
 #include <linux/types.h>
 #include <net/xsk_buff_pool.h>
 
+#define XSK_TX_USO_MAX_HEADER 256
+
 /* Header offsets are relative to the start of the supplied Ethernet frame. */
 struct xsk_tx_uso_info {
 	struct xsk_tx_metadata metadata;
@@ -19,12 +21,30 @@ struct xsk_tx_uso_info {
 #ifdef CONFIG_XDP_SOCKETS
 int xsk_tx_uso_validate(const void *header, struct xsk_tx_uso_info *uso,
 			u32 mtu);
+int xsk_tx_uso_parse(struct xsk_buff_pool *pool, const struct xdp_desc *descs,
+		     u32 nr, struct xsk_tx_uso_info *info, void *header);
+void xsk_tx_uso_prepare_headers(const struct xsk_tx_uso_info *info,
+				void *header);
+
 #else
+
 static inline int
 xsk_tx_uso_validate(const void *header, struct xsk_tx_uso_info *uso, u32 mtu)
 {
 	return -EOPNOTSUPP;
 }
+
+static inline int
+xsk_tx_uso_parse(struct xsk_buff_pool *pool, const struct xdp_desc *descs,
+		 u32 nr, struct xsk_tx_uso_info *info, void *header)
+{
+	return 0;
+}
+
+static inline void
+xsk_tx_uso_prepare_headers(const struct xsk_tx_uso_info *info, void *header)
+{
+}
 #endif
 
 #endif
diff --git a/include/uapi/linux/if_xdp.h b/include/uapi/linux/if_xdp.h
index cb0fbcff8d04..e143158d5280 100644
--- a/include/uapi/linux/if_xdp.h
+++ b/include/uapi/linux/if_xdp.h
@@ -134,9 +134,10 @@ struct xdp_options {
  */
 #define XDP_TXMD_FLAGS_LAUNCH_TIME		(1 << 2)
 
-/* Request UDP segmentation offload in XDP_COPY mode. Requires CHECKSUM.
+/* Request UDP segmentation offload. Requires CHECKSUM.
  * Segment size and IP header offset are in request.
- * With LAUNCH_TIME, scheduling applies to the start of the segmented packet.
+ * With LAUNCH_TIME (copy mode only), scheduling applies to the start of the
+ * segmented packet.
  */
 #define XDP_TXMD_FLAGS_USO			(1 << 3)
 
diff --git a/include/uapi/linux/netdev.h b/include/uapi/linux/netdev.h
index 9026e0414fbe..7373a355f8a7 100644
--- a/include/uapi/linux/netdev.h
+++ b/include/uapi/linux/netdev.h
@@ -62,11 +62,14 @@ enum netdev_xdp_rx_metadata {
  *   driver.
  * @NETDEV_XSK_FLAGS_TX_LAUNCH_TIME_FIFO: Launch time HW offload is supported
  *   by the driver.
+ * @NETDEV_XSK_FLAGS_TX_USO_ZC: UDP segmentation HW offload is supported for
+ *   AF_XDP zero-copy.
  */
 enum netdev_xsk_flags {
 	NETDEV_XSK_FLAGS_TX_TIMESTAMP = 1,
 	NETDEV_XSK_FLAGS_TX_CHECKSUM = 2,
 	NETDEV_XSK_FLAGS_TX_LAUNCH_TIME_FIFO = 4,
+	NETDEV_XSK_FLAGS_TX_USO_ZC = 8,
 };
 
 enum netdev_queue_type {
diff --git a/net/core/netdev-genl.c b/net/core/netdev-genl.c
index d2ccb1090496..cee2f9d391d1 100644
--- a/net/core/netdev-genl.c
+++ b/net/core/netdev-genl.c
@@ -58,6 +58,8 @@ XDP_METADATA_KFUNC_xxx
 			xsk_features |= NETDEV_XSK_FLAGS_TX_CHECKSUM;
 		if (netdev->xsk_tx_metadata_ops->tmo_request_launch_time)
 			xsk_features |= NETDEV_XSK_FLAGS_TX_LAUNCH_TIME_FIFO;
+		if (netdev->xsk_tx_metadata_ops->tmo_supports_uso)
+			xsk_features |= NETDEV_XSK_FLAGS_TX_USO_ZC;
 	}
 
 	if (nla_put_u32(rsp, NETDEV_A_DEV_IFINDEX, netdev->ifindex) ||
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 31658ab9d024..0dd32b3ca22e 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -560,6 +560,37 @@ void xsk_tx_release(struct xsk_buff_pool *pool)
 }
 EXPORT_SYMBOL(xsk_tx_release);
 
+/**
+ * xsk_tx_invalid_descs - account Tx descriptors rejected by the driver
+ * @pool: buffer pool the descriptors were consumed from
+ * @nb_descs: number of rejected descriptors
+ *
+ * Report descriptors that were consumed from the Tx ring but rejected by the
+ * driver in the tx_invalid_descs statistic. The driver must still complete
+ * them. With a shared umem the owning socket is unknown, so the descriptors
+ * are only accounted when a single socket transmits on @pool. The socket is
+ * looked up when the drop is reported, so if a socket is closed or bound on
+ * @pool after the descriptors were peeked, they can be accounted to another
+ * socket or not at all.
+ *
+ * Must be called from the context that peeks the Tx descriptors of @pool,
+ * normally the queue's NAPI poll, as the statistic is updated without
+ * locking.
+ */
+void xsk_tx_invalid_descs(struct xsk_buff_pool *pool, u32 nb_descs)
+{
+	struct xdp_sock *xs;
+
+	rcu_read_lock();
+	xs = list_first_or_null_rcu(&pool->xsk_tx_list, struct xdp_sock,
+				    tx_list);
+	if (xs && !list_next_or_null_rcu(&pool->xsk_tx_list, &xs->tx_list,
+					 struct xdp_sock, tx_list))
+		xs->tx->invalid_descs += nb_descs;
+	rcu_read_unlock();
+}
+EXPORT_SYMBOL(xsk_tx_invalid_descs);
+
 bool xsk_tx_peek_desc(struct xsk_buff_pool *pool, struct xdp_desc *desc)
 {
 	bool budget_exhausted = false;
diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index b0dd5a5cd19b..820f92eee556 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -169,7 +169,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
 	u32 segs = netdev->xdp_zc_max_segs;
 	u8 umem_flags = pool->umem->flags;
 	bool mbuf = flags & XDP_USE_SG;
-	bool force_zc, force_copy;
+	bool force_zc, force_copy, copy_uso;
 	struct netdev_bpf bpf;
 	u32 frame_size;
 	int err = 0;
@@ -198,6 +198,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
 				 pool->tx_metadata_len >=
 				 offsetofend(struct xsk_tx_metadata,
 					     request.network_offset);
+	copy_uso = pool->tx_uso_supported;
 
 	if (mbuf)
 		pool->umem->flags |= XDP_UMEM_SG_FLAG;
@@ -252,6 +253,13 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
 		goto err_unreg_pool;
 	}
 
+	/* The driver may look at the flag in ndo_bpf, so it needs the
+	 * zero-copy value by then.
+	 */
+	if (!netdev->xsk_tx_metadata_ops ||
+	    !netdev->xsk_tx_metadata_ops->tmo_supports_uso)
+		pool->tx_uso_supported = false;
+
 	bpf.command = XDP_SETUP_XSK_POOL;
 	bpf.xsk.pool = pool;
 	bpf.xsk.queue_id = queue_id;
@@ -266,13 +274,13 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
 		goto err_unreg_xsk;
 	}
 	pool->umem->zc = true;
-	pool->tx_uso_supported = false;
 	pool->xdp_zc_max_segs = netdev->xdp_zc_max_segs;
 	return 0;
 
 err_unreg_xsk:
 	xp_disable_drv_zc(pool);
 err_unreg_pool:
+	pool->tx_uso_supported = copy_uso;
 	if (!force_zc)
 		err = 0; /* fallback to copy mode */
 	if (err) {
diff --git a/net/xdp/xsk_tx_uso.c b/net/xdp/xsk_tx_uso.c
index d64c40e93e53..66e4f4cea6d3 100644
--- a/net/xdp/xsk_tx_uso.c
+++ b/net/xdp/xsk_tx_uso.c
@@ -1,7 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0
+#include <net/gso.h>
 #include <net/ip.h>
 #include <net/ipv6.h>
 #include <net/udp.h>
+#include <net/xdp_sock_drv.h>
 #include <net/xsk_tx_uso.h>
 
 /**
@@ -77,3 +79,113 @@ int xsk_tx_uso_validate(const void *header, struct xsk_tx_uso_info *uso,
 						   meta->request.segment_size));
 	return 0;
 }
+EXPORT_SYMBOL_GPL(xsk_tx_uso_validate);
+
+/* Zero-copy drivers get no skb, so check what netif_skb_features() checks
+ * in copy mode: the feature and the GSO limits of the device.
+ */
+static bool xsk_tx_uso_dev_ok(const struct net_device *dev,
+			      const struct xsk_tx_uso_info *info)
+{
+	u32 max_size = info->protocol == htons(ETH_P_IPV6) ?
+		       READ_ONCE(dev->gso_max_size) :
+		       READ_ONCE(dev->gso_ipv4_max_size);
+
+	return (READ_ONCE(dev->features) & NETIF_F_GSO_UDP_L4) &&
+	       info->gso_segs <= READ_ONCE(dev->gso_max_segs) &&
+	       info->len < max_size;
+}
+
+/**
+ * xsk_tx_uso_parse - snapshot and validate an AF_XDP USO packet
+ * @pool: pool owning the validated descriptors
+ * @descs: kernel-owned descriptors, starting at the beginning of a packet
+ * @nr: nonzero number of descriptors, including the final EOP descriptor
+ * @info: receives the snapshotted metadata and the parsed header layout
+ * @header: storage for at least XSK_TX_USO_MAX_HEADER bytes of packet header
+ *
+ * Metadata is snapshotted before using its offsets. The packet header is
+ * copied exactly once, before any parsing. @header must remain valid until
+ * DMA completes if this packet is transmitted.
+ *
+ * Return: 1 for a valid USO request, 0 without USO, or a negative error code.
+ */
+int xsk_tx_uso_parse(struct xsk_buff_pool *pool, const struct xdp_desc *descs,
+		     u32 nr, struct xsk_tx_uso_info *info, void *header)
+{
+	struct xsk_tx_metadata *meta = &info->metadata;
+	struct xsk_tx_metadata *user_meta;
+	u32 header_len, len = 0, i;
+	u64 flags;
+	int err;
+
+	user_meta = xsk_buff_get_metadata(pool, descs->addr, descs->options);
+	if (!user_meta)
+		return 0;
+	memcpy(meta, user_meta,
+	       min_t(size_t, pool->tx_metadata_len, sizeof(*meta)));
+	if (!(meta->flags & XDP_TXMD_FLAGS_USO))
+		return 0;
+	if (!xsk_buff_valid_tx_metadata(pool, meta, &flags) ||
+	    !xsk_tx_uso_flags_valid(flags) ||
+	    (flags & XDP_TXMD_FLAGS_LAUNCH_TIME))
+		return -EOPNOTSUPP;
+
+	if (!meta->request.segment_size ||
+	    meta->request.segment_size == GSO_BY_FRAGS ||
+	    meta->request.network_offset < ETH_HLEN ||
+	    meta->request.csum_start <= meta->request.network_offset ||
+	    meta->request.csum_offset != offsetof(struct udphdr, check))
+		return -EINVAL;
+	header_len = (u32)meta->request.csum_start + sizeof(struct udphdr);
+	if (header_len > XSK_TX_USO_MAX_HEADER || header_len > descs->len)
+		return -EINVAL;
+	for (i = 0; i < nr; i++) {
+		if (check_add_overflow(len, descs[i].len, &len) ||
+		    xsk_is_eop_desc(&descs[i]) != (i == nr - 1))
+			return -EINVAL;
+	}
+
+	info->header_len = header_len;
+	info->len = len;
+	memcpy(header, xsk_buff_raw_get_data(pool, descs->addr), header_len);
+	err = xsk_tx_uso_validate(header, info, READ_ONCE(pool->netdev->mtu));
+	if (err)
+		return err;
+	if (info->gso_segs > 1 && !xsk_tx_uso_dev_ok(pool->netdev, info))
+		return -EOPNOTSUPP;
+	return 1;
+}
+EXPORT_SYMBOL_GPL(xsk_tx_uso_parse);
+
+/**
+ * xsk_tx_uso_prepare_headers - prepare the copied header for hardware USO
+ * @info: layout of a request validated by xsk_tx_uso_parse()
+ * @header: header copied by xsk_tx_uso_parse()
+ *
+ * Call once after validation and before syncing the header for DMA. Removes
+ * the aggregate length from the partial UDP checksum seed and clears IP
+ * length/checksum fields for the segmentation engine. Single-datagram headers
+ * are unchanged.
+ */
+void xsk_tx_uso_prepare_headers(const struct xsk_tx_uso_info *info,
+				void *header)
+{
+	const struct xsk_tx_metadata *meta = &info->metadata;
+	struct udphdr *uh = header + meta->request.csum_start;
+	struct iphdr *iph = header + meta->request.network_offset;
+
+	if (info->gso_segs == 1)
+		return;
+
+	if (iph->version == 4) {
+		iph->tot_len = 0;
+		iph->check = 0;
+	} else {
+		((struct ipv6hdr *)iph)->payload_len = 0;
+	}
+	csum_replace_by_diff(&uh->check,
+			     (__force __wsum)htonl(info->len -
+						   meta->request.csum_start));
+}
+EXPORT_SYMBOL_GPL(xsk_tx_uso_prepare_headers);
diff --git a/tools/include/uapi/linux/if_xdp.h b/tools/include/uapi/linux/if_xdp.h
index cb0fbcff8d04..e143158d5280 100644
--- a/tools/include/uapi/linux/if_xdp.h
+++ b/tools/include/uapi/linux/if_xdp.h
@@ -134,9 +134,10 @@ struct xdp_options {
  */
 #define XDP_TXMD_FLAGS_LAUNCH_TIME		(1 << 2)
 
-/* Request UDP segmentation offload in XDP_COPY mode. Requires CHECKSUM.
+/* Request UDP segmentation offload. Requires CHECKSUM.
  * Segment size and IP header offset are in request.
- * With LAUNCH_TIME, scheduling applies to the start of the segmented packet.
+ * With LAUNCH_TIME (copy mode only), scheduling applies to the start of the
+ * segmented packet.
  */
 #define XDP_TXMD_FLAGS_USO			(1 << 3)
 
diff --git a/tools/include/uapi/linux/netdev.h b/tools/include/uapi/linux/netdev.h
index 9026e0414fbe..7373a355f8a7 100644
--- a/tools/include/uapi/linux/netdev.h
+++ b/tools/include/uapi/linux/netdev.h
@@ -62,11 +62,14 @@ enum netdev_xdp_rx_metadata {
  *   driver.
  * @NETDEV_XSK_FLAGS_TX_LAUNCH_TIME_FIFO: Launch time HW offload is supported
  *   by the driver.
+ * @NETDEV_XSK_FLAGS_TX_USO_ZC: UDP segmentation HW offload is supported for
+ *   AF_XDP zero-copy.
  */
 enum netdev_xsk_flags {
 	NETDEV_XSK_FLAGS_TX_TIMESTAMP = 1,
 	NETDEV_XSK_FLAGS_TX_CHECKSUM = 2,
 	NETDEV_XSK_FLAGS_TX_LAUNCH_TIME_FIFO = 4,
+	NETDEV_XSK_FLAGS_TX_USO_ZC = 8,
 };
 
 enum netdev_queue_type {
-- 
2.38.1

