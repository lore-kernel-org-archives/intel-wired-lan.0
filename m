Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1AE606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 16:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=q4mpBaQS;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cfY/kba3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B2B180C8A;
	Wed,  9 Dec 2026 16:29:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vxJbStIb2msV; Wed,  9 Dec 2026 16:29:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C5CC580CA9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833741;
	b=qfOfMZMjebLf2U0zn4r0kwaUWtb6Nyqe1s9E5x6CXgQWjAvFHzPjnFCR8HIrAo4cr8mT
	 Enx8VAK+y+eSVI1qdiK+RNOAYkzF1QQuXQyJ/22mNxayrzWCx4ga+tp8BWr+8faLM5hUR
	 6graEaMJN2RxSQLZK6l6RzLY5IIgHcABlqw+dFBrIozM+HrFpvKCqCIDAQX/NWHnaAgw1
	 aAtw9V7GurwoU7wsy6rXk/drlXV0NKO2QGPH2u86m+vJJD0MBuVhCBFEj/E6BDhuXUQKY
	 1NvIrPFYra1rEPU2LF5kHFwX9uMOB8u/xzQ3nT/te4MDzTLiCT8C5sCQwfgQG0Quf9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833741;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 X-Scanned-By:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QOVGHBsq7HlQr8niLlxnfeVQgphSp3Se3NYUeHpRLs0=;
	b=qdwxd5h3T9z9wwjRlAMbk0BMTT5Elmyz+bqXcgy29Q/7tc3tysKEWHnv7ZsxZZFp0MWW
	 Wb6cA1MWkOKuh7lPmSmsdEs5/v0Ax0Izh8ws80kCz9IK0+QwoFNwkuDRjY/WS9j45oX+l
	 sepfSHiyTCkHBVJ3+261qH02YX7W6dGNWS7fv5cBNz4+1EQZcSCnzSjXLGMPKDOVOzQXi
	 355BuIJy1S39iWxCv6OEjJu5tr4EwyKkqO7YO13jN2QUexFse5WDF/DSk6+G8hYnCdKWH
	 2HIjLRBXS0ZbPoU16EADBW8sNhVaqcoO3iixGzyckUGqrDkEIqvNorX4Se6E2t3GMSg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796833741;
	bh=QOVGHBsq7HlQr8niLlxnfeVQgphSp3Se3NYUeHpRLs0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=q4mpBaQSLokPejsQzT3367zr/pxrQog6rl40noUH0SF7PGtNXNYmBtWZmGrsLsgJm
	 4HPn85ejviNFndmOSc0+tR+OkUaZWwMhtT4ysxHsTHRSA8EOUd437gGT/OtomG5dMo
	 lknXgj+/BH7uoiq5PfF6318CbYO4gA7/5+6yFkuVD2n96RWtuXe/xw3V6v5AQSq7PI
	 19APSfO7D3NaUdIHckikXvXcpF1+F5RPSdOezOG5YqbKwtqmj7bPmjzpV0P+wcOxaj
	 vJPoOR9BCFSj1Rg8U8IMqUL2RRdCk5ssmSRJD+b1q0MaHU8PInAMWLSI1ayH9kdgf6
	 AmqIr46jgxe6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C5CC580CA9;
	Wed,  9 Dec 2026 16:29:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5BC8A4DD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 16:29:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 409916084E
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 16:29:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id csZkGBsE8ZBE for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 16:28:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 562A760685
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=jramaseu@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=cfY/kba3
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 562A760685
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 16:28:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796833739;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=QOVGHBsq7HlQr8niLlxnfeVQgphSp3Se3NYUeHpRLs0=;
 b=cfY/kba3TROUOPrzhhZyjNRMKnTfEuSvMmq55VTbeFEfCR9FMYIQHoegPsvTDwoBECz36c
 8WUNyRcX4cZqJ+S3zTXx91PmrEGL2/Re0VtD9HaM7noojtai/YMeY6u+bFYmjgFfhTfKK3
 dazEa/UsQtICzvna9GP/FUNqezPA4Ls=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-480-hsKAyRq-NJ-07mc5Cb-o-g-1; Wed,
 9 Dec 2026 16:28:51 +0000
X-MC-Unique: hsKAyRq-NJ-07mc5Cb-o-g-1
X-Mimecast-MFC-AGG-ID: hsKAyRq-NJ-07mc5Cb-o-g_1796833729
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8DE7818D91C0; Wed,  9 Dec 2026 16:28:49 +0000 (UTC)
Received: from jramaseu-thinkpadt14gen5.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 97CFB195606E; Wed,  9 Dec 2026 16:28:46 +0000 (UTC)
From: Jakub Ramaseuski <jramaseu@redhat.com>
To: intel-wired-lan@lists.osuosl.org
Cc: poros@redhat.com, anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 Jakub Ramaseuski <jramaseu@redhat.com>
Subject: [PATCH iwl-next v3 0/2] ice: share RSS hash profile IDs between PFs
Date: Wed,  9 Dec 2026 17:28:31 +0100
Message-ID: <20261209162833.2006828-1-jramaseu@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: rLZrGFeSm8LA7Ef41jW1_a2pWTBp2Ve-ESQVrmIO3nE_1796833729
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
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
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DDP package gives all PFs of a device 126 RSS hash profile IDs, and
since commit a6d63bbf2c52 ("ice: Implement RSS settings for GTP using ethtool")
the default RSS configuration of each PF takes 19 of them. On devices
with 8 PFs, like the E830-XXVDA8F, the PFs probed last lose part or all
of their default RSS, and RSS configurations requested later fail,
for example for VFs:

  ice 0000:6c:00.0: ice_add_rss_cfg failed for VF 0, VSI 2, error:-5

The PFs configure the same profiles, and firmware already lets them
share an ID - what is missing is a way for a PF to find the ID another PF
uses for an extraction sequence. This series keeps a list of the shared
IDs in struct ice_adapter.

Dropping part of the default RSS configuration, for example the 12 GTP
entries added by a6d63bbf2c52, would also make it fit, but it would take
the default GTP hashing away from users, which feels more like
a step back, and it only moves the limit: without sharing, the IDs
grow with the number of PFs times the configurations of each,
so VFs and ethtool settings can exhaust them again. With sharing,
they grow with the number of distinct configurations.

Patch 1 fixes a profile ID leak on the error paths of ice_add_prof(). It
is independent of the rest and comes first, so that it can be backported
on its own.
Patch 2 shares the IDs of the default RSS configuration, which fixes the
exhaustion.
Patch 3 shares the IDs of all RSS profiles added through the flow API
(ethtool, VFs, replay).

On an E810-CQDA2 split to 8 PFs, with a VF on each PF and the same
"rx-flow-hash" settings on every VF, the PFs hold 126 IDs and fail 70
allocations before the series, and hold 37 IDs with no failures after
it.

Patch 2 and 3 were also checked on an E830-XXVDA8F with
one VF per PF and "rx-flow-hash {tcp,udp}{4,6} fn" on each,
all 32 changes succeed with no ice errors.

The series is for iwl-next although patches 1 and 2 carry Fixes tags:
sharing profile IDs between PFs is a new feature rather than a plain
fix, and patch 2 builds on the shared devlink instance holding struct
ice_adapter, added by
commit 6381ef1b1338 ("ice: use shared devlink to store ice_adapters instead of custom xarray")
which is not in net, and it is too large for net.

Notes for reviewers:
- CORER, GLOBR and EMPR clear the IDs of all PFs, and every PF empties
  the list while preparing for such a reset, before it can allocate
  again. A PF that prepares late can drop entries made by a PF that has
  already rebuilt; that only costs sharing, the IDs stay valid and are
  freed as private ones. Skipping the flush on some PFs would instead
  let a PF join an ID the reset freed, which firmware may meanwhile have
  given to a PF the list does not track (DPDK, a PF assigned to a VM).
- Sharing relies on the device serial number identifying one device,
  like the rest of struct ice_adapter; E825C and devices without a
  serial number don't share.

Changes in v3:
- Rebase on current dev-queue.
Changes in v2:
- Squash patches 2 and 3, so the series no longer adds the shared flag
  and __ice_flow_add_prof() only to remove them again (Przemek)
- Use scoped_guard() instead of guard() (Przemek)
- Name the error variables in new code err, declare the loop counter
  in the loop header (Przemek)
- Drop the special case for devices without a serial number (Przemek)
- Drop the comments that repeat the code, reword the one on stale
  entries (Przemek)
- Drop the zero initialization of struct ice_rss_hash_cfg, which only
  the shared flag needed
- Link to v1: https://lore.kernel.org/all/20261126123114.893916-1-jramaseu@redhat.com/

Jakub Ramaseuski (2):
  ice: release the profile ID on ice_add_prof() error paths
  ice: share RSS hash profile IDs between PFs

 .../net/ethernet/intel/ice/devlink/devlink.c  |   2 +
 drivers/net/ethernet/intel/ice/ice_adapter.c  |  12 +
 drivers/net/ethernet/intel/ice/ice_adapter.h  |   7 +
 .../net/ethernet/intel/ice/ice_flex_pipe.c    | 355 +++++++++++++++++-
 .../net/ethernet/intel/ice/ice_flex_pipe.h    |   9 +-
 .../net/ethernet/intel/ice/ice_flex_type.h    |   1 +
 drivers/net/ethernet/intel/ice/ice_flow.c     |   5 +-
 drivers/net/ethernet/intel/ice/ice_main.c     |   5 +
 8 files changed, 384 insertions(+), 12 deletions(-)

-- 
2.56.0

