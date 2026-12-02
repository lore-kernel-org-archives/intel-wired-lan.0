Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218CC606A6A4
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 21:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=IEVHByth;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BjZ33ot5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F07E3506F9;
	Wed,  2 Dec 2026 21:11:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g14mdQvGjXNq; Wed,  2 Dec 2026 21:11:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1949C506C3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796245868;
	b=M5WdxoTNJQORYDvp9lCWCT0r4Lx+7ROO22XugilRzjVXzcGE4D7R0EQm72fIw55yDp5K
	 n1wJWV3SdARClqEYlRRE5zWso6z2XICRA2MmL6B07P5sKdyhxiZ09W1f44sHoHh9eQPQZ
	 V5FQ3BrwccmOo20Xmm5PQZ/2ipCeBBdDvCXya3k3syajIG3Bqd18IYsuyGDsFQiZshf3c
	 QBzs6xBBD2rS08Pby2gin4PMLZIKZ8HL2kj/EMosviI1LMtHLPer5doSOuCuYs89QVzs2
	 pGPm6JGVYi7kd3MrmSSzldPkU3QJX5T3+FwAZlFG5EQkqqLFCJt+miYcrtEBGIad3/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796245868;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 X-Scanned-By:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=wiveLyHMb78y6DYTTda1LhH/Qg1M02Y/E4fY5jjFkyg=;
	b=nmp8ZyKXklLOVPrhR5hijOsML89Zw/FTW2IC0RCm28zuK7DYd+LSUFSQTzF1msFesWl3
	 7PEDbgYMFRdQ7plJi/tqoRkoByrfjLGW08T2SCFd09HBrfx5cV6qvi+xe3mJybK7/1dal
	 sx+B6ew1uHYCSXucy7qVkxeqAhkdBQ5CzGI5d6Cqir5s9ycgY7lkXjkehbLyE34oLFfij
	 n4lItADkHD0P/ijXtMGInt7KTyEZ/PrrwXlpPHkY038o9p+vT0D9xNfsLT+9GmqQ2K0SJ
	 f8QgelwZk2ctnnPHKV8S9dYhAg7YBeCjdav7hfT3XFSQmzlx47XbF16fk+2L0cLhg3g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796245868;
	bh=wiveLyHMb78y6DYTTda1LhH/Qg1M02Y/E4fY5jjFkyg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=IEVHBythrpYo7CbIO2VR2sS1wo3WjXlR/iLuRNdHlQKDTrA+oefMH7+TB99UHq6QM
	 vUop/cf40BnQW/8dUyowClyvYnA7JkDC1iUvHeGRInObfuPM/KgOvAaERAAwG+uX2i
	 TyJYizL6wtb6Lq88zWtY5GMWyrtOcn2mbUDbwoyiioEGDKojhRjwGWMViB9i3clQlJ
	 uwd5Nl08s4RKS14KI+LgsGLaGysm0XV62Qa/sh3dmFpmALDJ0dAIJTNPe3jklagBn7
	 2SlkkFYA5X5v6mOrgRzJAEti9s416hsrRFeEtZUW01UWuICy91jrqrGVpWq7D0VkRc
	 7suhEFJ1OKJ6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1949C506C3;
	Wed,  2 Dec 2026 21:11:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8CD9B39B
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 21:11:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 71FF06F937
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 21:11:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0nFVkUoVuuqJ for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 21:11:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DBCF96F60B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=BjZ33ot5
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DBCF96F60B
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 21:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796245864;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=wiveLyHMb78y6DYTTda1LhH/Qg1M02Y/E4fY5jjFkyg=;
 b=BjZ33ot5FHc/vJ/aukldhJCAfPWTXsZl3d5neuq33W108jwZH0QOSEUY8DdJIIIM/GAwka
 3lcbwC9vUoxAOQzM6OTX5EX5W9qZrh6LacF7o0o7BGj9DUGo86gMwiiKkQqxOUGXsp1Pj1
 UsbwMSbqyATO08EGHdKhIYuV+WZp2KM=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-510-wjMoUkTDN6ewCVEHWMPbBQ-1; Wed,
 2 Dec 2026 21:10:56 +0000
X-MC-Unique: wjMoUkTDN6ewCVEHWMPbBQ-1
X-Mimecast-MFC-AGG-ID: wjMoUkTDN6ewCVEHWMPbBQ_1796245854
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7C39718301B1; Wed,  2 Dec 2026 21:10:53 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.tpbc.com
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D6434B83; Wed,  2 Dec 2026 21:10:49 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev@vger.kernel.org
Cc: Petr Oros <poros@redhat.com>, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Alexander Nowlin <alexander.nowlin@intel.com>,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] ice: DPLL init fixes for E810 timing boards
Date: Wed,  2 Dec 2026 22:10:43 +0100
Message-ID: <20261202211046.3007751-1-poros@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: Z3Bd5SHESeAk3AMy6VIkt3vql1JXPljGj4FD1Qr0-y4_1796245854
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for E810-C timing boards the driver's static pin tables were
not written for, seen on a board whose netlist has no PCA9575 clock mux
and whose CGU reports more pins than the tables describe. The first
layout is a reference design of its own, Intel ships it as the
E810_C827_SyncE_SFP_SEC NVM configuration.

Patch 1 keeps the DPLL registration alive when the PCA9575 clock mux is
missing. Today the lookup fails and the driver gives up on the whole
DPLL, so userspace loses both devices and every pin.

Patch 2 stops the SMA and U.FL wrapper setup from indexing the input
and output arrays at fixed positions when the driver has already fallen
back to generic pins, where those positions can lie past the end of the
arrays.

Both are tested on an E810-T with the mux present, with the mux hidden
from the driver, and with the generic pin path forced, and on the board
above, where both DPLLs now lock.

A follow-up for iwl-next derives the generic pin names from the pin
classification the firmware reports, so such boards get addressable
pins instead of ambiguous numbers.

Resending directly to netdev. The series went through review on
intel-wired-lan and collected tags, but was never picked up.

Changes since v1:
- repost to netdev, no code change
- review tags collected in the patches

Link to v1:
https://lore.kernel.org/all/20260917190258.3239282-1-poros@redhat.com/

Petr Oros (2):
  ice: fix DPLL registration on boards without the SMA clock mux
  ice: skip the SW pin description on boards with generic DPLL pins

 drivers/net/ethernet/intel/ice/ice_dpll.c | 33 +++++++++++++++++------
 1 file changed, 25 insertions(+), 8 deletions(-)


base-commit: 7c13d5d5afb4ba2e8634fe5aa0a9f2bca235cb4b
--
2.56.1

