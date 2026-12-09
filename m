Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C74606A680
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 14:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=X55DuWjv;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=THiQwWE9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 759A080619;
	Wed,  9 Dec 2026 14:33:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c7worQ5FK3dq; Wed,  9 Dec 2026 14:33:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9A18980886
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796826788;
	b=UIPRuB/vbvgUxbzG+TqCKncx/yANM8wsURO14vnfBdMwT5NrsXNsY6xk6nsWIWLvHq7P
	 qtOaC0ivP/rorg5L+b3qe4fWc/150LlgTMNKmaQmNai26fF1yRbQeJcnkRJPH8lbeQ4WU
	 XtxYVDAb3V/wayk41TibhUNaWZ5jPE5b/2MxxP7lrA8o7wfE5jyW/jmShACqHaBwJ7cJc
	 O2TIE4t7faxFGqcTqgPcVp0DdO2A8C5fr5zVtVtV7rgBSoQXavw3k0vH7KX+6qiz1F/N0
	 YOXQPjP6y2G8Dfn5/mMUZK9pPIT661HFhQdcRtroyB09Ttyv/qaQKAjuhokK7eSYkXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796826788;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=syLtcIfwgiiTlxI9902Jmaw8rHYFGJkXx0/4bGoaPkg=;
	b=G2ZsyQEtZyxrPYVqMUpN53jB2E4vepadOPfbtWtDDH/Uhr4E9DOrNQtTOdzctfgE+M37
	 1Dd5Kp+l7gsPi5UtIhG3H56vyXRQvJRqtEUDeoLUa0/1qR+RprHFzDzdBDS7ZhhVkQNh9
	 CyyPWy/QCBZZM/UZMpKuZnpR0XwaYkE9iYMCSJn5uebRpDqQCkbd4HvdpKCia5jzkFIAi
	 h7h0FINnd5XouURcFmRIgDIvhRM8XR8d0dxIEYtKVBsZLFjWfOmsPQaGTjazphPZJRy7N
	 T6VtvaT2//+ig9wY6EXoi9DYY5pwgNXJDqvmGHV8mUD00imDspi3kI9Mt+zbsIt66DA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=THiQwWE9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796826788;
	bh=syLtcIfwgiiTlxI9902Jmaw8rHYFGJkXx0/4bGoaPkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X55DuWjvgfbxmezdSblP4WRqzYbeqFLQyTSwY/cyoVRCzh2oxUwuziRYf2NSZ8W9+
	 GtaYCo7wymitSe/yw/YhAxUwbV6x3r09hx4MLs7wgsgTcycQlyhfMirp1TIptuHXia
	 VfgNr2oWxKmZKo7hgLlzYpqUS7egOymL0JOX/zg4j3ipEFemnrMen8bt6KkNTH31wM
	 8sRa4sDugwOzYALaW53wdA+1unHRRKF+riWR+4yDUwxAoHLIBFu5qaWUsJ8ZLzh3r4
	 R96u41j7aPwElMz0D0oeuqPvM/op+7mI0VBuZW+e4IzaKyLI/mAuSGi6871gK6kz7X
	 zbt7K+D93H/Sw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9A18980886;
	Wed,  9 Dec 2026 14:33:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 440B99E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:33:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2A07D8096E
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:33:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QljVyYOqLIfV for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 14:33:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F3C4A80886
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=THiQwWE9
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F3C4A80886
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796826786;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=syLtcIfwgiiTlxI9902Jmaw8rHYFGJkXx0/4bGoaPkg=;
 b=THiQwWE919bhLpWiOxR7x1hG0ianryByMnKe3zczsT0HkBMcHHHxUEjc6eaCCM1Fi2HmpH
 wL0EPfG3wPk9sCrLy93v4wt//mE/PkfBofFyCB5fy3+HCxjS44pjgiglbM6iek1jO8+Z+M
 oLxcPSfYsPqGuff4rto1icsRrBMkmcI=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-453-uLzm21i1OnGno_RfY4OxCg-1; Wed,
 9 Dec 2026 14:32:59 +0000
X-MC-Unique: uLzm21i1OnGno_RfY4OxCg-1
X-Mimecast-MFC-AGG-ID: uLzm21i1OnGno_RfY4OxCg_1796826770
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2E9FD185BD4D; Wed,  9 Dec 2026 14:32:48 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 643721956064; Wed,  9 Dec 2026 14:32:41 +0000 (UTC)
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
Subject: [PATCH net v3 06/10] ice: keep adding MAC filters after one that
 already exists
Date: Wed,  9 Dec 2026 15:31:46 +0100
Message-ID: <20261209143152.1367868-7-poros@redhat.com>
In-Reply-To: <20261209143152.1367868-1-poros@redhat.com>
References: <20261209143152.1367868-1-poros@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: a_G5t8EJR_cBNCV16_L1-rRz_2YsroAIdz485V9WHTQ_1796826770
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ice_add_mac() returns as soon as one entry of the list fails, including
-EEXIST for a filter that is already programmed for the VSI. The rest of
the list is never added. ice_vsi_sync_fltr() treats -EEXIST as success,
so the skipped addresses are considered synced and their traffic is
dropped until they are removed and added again.

In a test that adds 50 multicast addresses to a port in a burst with
the port MAC address in the middle of it, 19 of them were left without
a filter.

Continue with the next entry on -EEXIST and report it once the whole
list has been processed. Other errors still stop the loop.

There is no i40e counterpart of this fix, i40e keeps its MAC filters in
a hash with a state per filter and syncs them differently. It was found
while building a reproducer for the MAC filter overflow handling that
i40e fixed in commit e58872398684 ("i40e: fix disabling overflow
promiscuous mode") and commit 7363115efb04 ("i40e: do not force filter
failure in overflow promiscuous").

Commit bbb968e8b34c ("ice: Fix issues updating VSI MAC filters") dealt
with the same problem for the VF MAC filter requests, which are now
added one by one with -EEXIST tolerated, but left ice_add_mac() and the
PF filter sync as they were.

Fixes: 89f3e4a5b762 ("ice: Do not bail out when filter already exists")
Tested-by: Alexander Nowlin <alexander.nowlin@intel.com>
Reviewed-by: Ivan Vecera <ivecera@redhat.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Petr Oros <poros@redhat.com>
---
v3:
- no change

v2: https://lore.kernel.org/all/20261207102028.1027184-7-poros@redhat.com/
v1: https://lore.kernel.org/all/20261002130752.2597259-7-poros@redhat.com/
---
 drivers/net/ethernet/intel/ice/ice_switch.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_switch.c b/drivers/net/ethernet/intel/ice/ice_switch.c
index d873eda9af8260..ecd021bbc98f89 100644
--- a/drivers/net/ethernet/intel/ice/ice_switch.c
+++ b/drivers/net/ethernet/intel/ice/ice_switch.c
@@ -3636,7 +3636,9 @@ int ice_add_mac(struct ice_hw *hw, struct list_head *m_list)
 
 		m_list_itr->status = ice_add_rule_internal(hw, ICE_SW_LKUP_MAC,
 							   m_list_itr);
-		if (m_list_itr->status)
+		if (m_list_itr->status == -EEXIST)
+			status = -EEXIST;
+		else if (m_list_itr->status)
 			return m_list_itr->status;
 	}
 
-- 
2.56.1

