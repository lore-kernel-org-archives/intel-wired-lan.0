Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25597606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 14:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=T7IqFFc7;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bs48iOGS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F328280D7C;
	Wed,  9 Dec 2026 14:32:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DEdhJumHH4kF; Wed,  9 Dec 2026 14:32:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1569080F24
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796826735;
	b=WUXMLQmBtNNwOy9ucvYhIm97WQO7E7vO6mJLwKU+6eYJMU19R0zGtXpqEmLmokq5kePf
	 lN1UnydUrcagNsRPwbGQ1zE1pBvxCCEJTIQ2TZ+MlVEV3WVCx4i/Jl95z5UFLJxyyKxOp
	 IOq34YvwI4hh2vCYVEUmviJIdeXvv3qsAeHi/sIWk2UJabEjXyYZKACNigMp9ZUgX4gIp
	 7h9OReW/mITZypvv30NHQEGrIgoqAdJHXo1HHNUlID7xpgJix0nfZ0E1MTqAhEqtausK9
	 8FP+ibSaiQ1j4SoDnw7UeZTgDeft8g9jB+6AHnwGODquDHyyvRn1Mv/z8qai7BVTLHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796826735;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 X-Scanned-By:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=uXYkTGcFN1w8bDghad0aMYGWeXdFd43PVcIoTDHccZ8=;
	b=G1CpCazmR0MRFnZmRASxqNC9Az2Ojjdu+m0s7IBIkndY0ShHzp2w1MOB6skaUlLzBvkL
	 qaPoJywVFSbdLn4q3PAqZqxwJ7kuWifyuQgQPq+XCNIoJQAo9ZtM/ClIDDLQhDdxlswCp
	 y6ZZFL0mJmVOiy2Ivfgjt9kxQKvYKrJLULI//BPGKINMygr88wc73uwJCwiIjEgED9yT4
	 OEPr9jVdenvW4d5N01iBGJO575EHAjD7FShZ0lMY4rfAQye0P5ZU/uW+jYDEyGGMVlUXt
	 vRQCINnrAXtJRzgksooZ5tM1DI/klFoi/KlZzNsgPEGKIG4LPoTSuSpsry38D15BeVg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796826735;
	bh=uXYkTGcFN1w8bDghad0aMYGWeXdFd43PVcIoTDHccZ8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=T7IqFFc7ynNRHHH/8J2MggVYYichEfrDWQm4Qxd2vFP2yJRYQCmcmLELfiKzxAYmo
	 fh/aBoyPWiSUIdVsO34Z0S4v4OMrmzG7kvqkHaH8G53f+Cogi/3Pi9ebudwpAYFNl3
	 Z64F6iMO7B2mMmUJwtfsOB4HHuawxYGuFcxEuhQkjUyrpwwtPl6ONUkdua6YlmpyLu
	 fyO+e37qTFLCNapYkB86dreFefXIalaAsSgAV5V7UifkdK68ZGZjuiv6L8DSteDiWv
	 aZMBx6pdunqG2BZXlFeVe69B7Zdd2HdkPUHTwhdHj8ww0hNsPoX2G3QafNkQRwAvCs
	 t085sv+hXiHCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1569080F24;
	Wed,  9 Dec 2026 14:32:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3AB639E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:32:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 20B14607D4
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:32:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i3OlWw7dYyzs for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 14:32:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 36D02605F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256
 header.s=mimecast20190719 header.b=bs48iOGS
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 36D02605F3
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796826732;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=uXYkTGcFN1w8bDghad0aMYGWeXdFd43PVcIoTDHccZ8=;
 b=bs48iOGSl1od5d7itV1mp5jIznxdB96Fh38w+3f5BdDI50gYRKSrSliyFm/EpMtkjsv8OU
 wIy1WmALHcD6zZ3ljj93j03+7ZT9ipG4noi8s7qfdzBl3kAG9iOWHdkb6SU4gu//dnuaLS
 Vgr8pf6jt1K7xYwIdaD1onwe+LDDS24=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-210-jYs_PZJgMAOmqAw06X5ugg-1; Wed,
 9 Dec 2026 14:32:06 +0000
X-MC-Unique: jYs_PZJgMAOmqAw06X5ugg-1
X-Mimecast-MFC-AGG-ID: jYs_PZJgMAOmqAw06X5ugg_1796826723
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 94B761851071; Wed,  9 Dec 2026 14:32:02 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 0548B1956068; Wed,  9 Dec 2026 14:31:54 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev@vger.kernel.org
Cc: Petr Oros <poros@redhat.com>, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Henry Tieman <henry.w.tieman@intel.com>,
 Anirudh Venkataramanan <anirudh.venkataramanan@intel.com>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>,
 Preethi Banala <preethi.banala@intel.com>,
 Kiran Patil <kiran.patil@intel.com>, Dan Nowlin <dan.nowlin@intel.com>,
 Stephen Hemminger <stephen@networkplumber.org>,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org,
 bpf@vger.kernel.org, Alexander Nowlin <alexander.nowlin@intel.com>,
 Ivan Vecera <ivecera@redhat.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net v3 00/10] ice: port missing i40e fixes
Date: Wed,  9 Dec 2026 15:31:40 +0100
Message-ID: <20261209143152.1367868-1-poros@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: hmDKBvLuIHE_c0jH7W2nek2px1y0_Q-xkCTsKksr5as_1796826723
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
	SPF_HELO_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes bugs in ice that have been fixed in i40e, some of them
years ago, but are still present in ice. They were found by going
through the i40e history and checking each fix against the current ice
code.

Patches 3, 6 and 8 have no i40e counterpart. They showed up while
verifying the ports and are kept in the series. Patch 3 was found while
testing patch 2. With the IRQ unwind fixed the netdev still could not be
opened again after the failed ndo_open, so patch 2 alone does not make
that error path recoverable. Patch 6 was found while building a
reproducer for the i40e MAC filter overflow fixes. Those are not part of
this series, because a full switch table on E810 leaves no room for the
promiscuous rule either. Patch 8 was found while checking the i40e PF
reset fixes. It is an ice regression of the poll loop timeout check,
which i40e does correctly.

Every patch was checked on E810 before and after the change. Patches 1,
4, 5 and 6 have plain reproducers, which show UDP tunnel offload lost
after CORER, an always empty default XPS map, VF tx_dropped stuck at
zero and multicast filters silently not programmed. Patches 2, 3, 8, 9
and 10 need conditions the test box does not hit on its own (a failing
request_irq, a hung PFR, a WoL capable port, counters past 2^32) and
were verified with fault injection. Patch 7 was verified by filling the
switch table, with debug prints for the failure analysis.

An LLM was used to go through the i40e history, to write the
reproducers and fault injection hooks and to draft the patches and
changelogs. All of it was reviewed, and every fix was tested on E810 as
described above.

Resending directly to netdev. The series went through review on
intel-wired-lan and collected tags, but was never picked up.

Changes since v2:
- patch 1 takes rtnl_lock around udp_tunnel_nic_reset_ntf() and skips
  the replay in Safe Mode, both came out of the Sashiko reviews of v2.
  It looks the netdev up only once RTNL is held, since the netdev can
  go away while the rebuild waits for the lock. Its commit message no
  longer says that rtnl_lock is not needed
- patch 1 changed code, so it does not carry the Reviewed-by and
  Tested-by tags it had in v2
- patch 3 uses a different name for the new error label, as Przemek
  asked, and carries his Acked-by
- patch 7 says in its commit message that a full send queue returns
  -ENOSPC as well, no code change
- rebased on net, the other patches did not change

The reviews of v2 also point at problems that are there without this
series. They are not addressed here, see my replies in the v2 thread.

Changes since v1:
- repost to netdev, rebased on net, no code change
- patch 7 has a second Fixes tag, for the ice_vsi_sync_fltr() part
- Reviewed-by and Tested-by tags collected in the patches
- Assisted-by tags dropped, the process documentation no longer asks
  for them

Link to v2:
https://lore.kernel.org/all/20261207102028.1027184-1-poros@redhat.com/
Link to v1:
https://lore.kernel.org/all/20261002130752.2597259-1-poros@redhat.com/




Petr Oros (10):
  ice: replay UDP tunnel ports after a core or global reset
  ice: fix IRQ freeing in ice_vsi_req_irq_msix() error path
  ice: stop the LAN Tx queues when ice_vsi_open() fails
  ice: restore the default XPS map after a netdev TC change
  ice: report VF tx_dropped with tx_errors instead of tx_discards
  ice: keep adding MAC filters after one that already exists
  ice: take the switch rule AQ error from the response descriptor
  ice: detect a PF reset that does not complete
  ice: program multicast magic wake before tearing down the main VSI
  ice: fix unsigned stat widths

 drivers/net/ethernet/intel/ice/ice.h        |  8 ++--
 drivers/net/ethernet/intel/ice/ice_common.c |  2 +-
 drivers/net/ethernet/intel/ice/ice_lib.c    |  6 +++
 drivers/net/ethernet/intel/ice/ice_main.c   | 44 +++++++++++++++------
 drivers/net/ethernet/intel/ice/ice_sriov.c  |  2 +-
 drivers/net/ethernet/intel/ice/ice_switch.c | 17 ++++++--
 6 files changed, 58 insertions(+), 21 deletions(-)


base-commit: 8a1263432522e04e3e56b2af6925cae8ab271566
-- 
2.56.1

