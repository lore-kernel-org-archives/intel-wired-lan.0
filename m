Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320E7606A320
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 16:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=1RlKh1G/;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=jsoFFDGC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E84856076A;
	Mon, 30 Nov 2026 16:22:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lNOkbcoIe6zz; Mon, 30 Nov 2026 16:22:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A91F26076B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796055725;
	b=mG/x86Mi/HZF5ZY4pgtCg7q6oE/ksZi3qHRRaZMfNzKVNNeLBj1ztm4ctlyBohgG1g32
	 pq5T3VcZX6blBYvNJB56OLCB6vhk2TdNsA621uffvaYlPdaBay0ZKaBLZhsS1zlHTX8AM
	 Aq62a8sCXLNuEZeqF8UXHJ1XeMcE5u37DASwhX5WsEnh+/8p6355eucj6Hdsg/mDI9Cs7
	 dxkKZY9sYc9axF13w5WVRabatUWg4HY2fNhhhEX4rS7gZd5IY9S/sAWTWahsURm4gq7OV
	 CBRH6GU2eC6Tl9hv3OnHT4s7+873+u6FP3WhGchk0XuyMu9/ZzncwrEROq1zsfV1ixA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796055725;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:
	 X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3O++9cFaFQX1xStaQ4AA838XUZsWOaUKNYAROFpPYxk=;
	b=lAVArfOLRa5wce4FaluNvokmK+O+YD5Pa0Ioxz93xsPV9v/XoKIfgoT0FyAniHz8U/7P
	 l/Il6krMVIxYXERL6/AZsChqk/2ZeE0dx1AytcoJwPcpYA8xWin6zYGT2UiUJW0INt19D
	 osOIRTttn2wC+KrmsXZBYw53iK/H/eWtUJZPlY4+O56+n3zbwUq0Wgy3MEBvdDw2mRA1F
	 QtjJ6RDuMy7+sBr/QPSnGcp1lWsGDix0pUUbgDcBMjFtrmxWkIdKqWltnragXJa5/NMgE
	 6uJwCYnf1QaAXO/1nJwGrHI9hKVMs3axp0X/7zKUXBw0R6o4GMS9heTThj2EhOJC8yA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=jsoFFDGC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796055725;
	bh=3O++9cFaFQX1xStaQ4AA838XUZsWOaUKNYAROFpPYxk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1RlKh1G/OONcVXdxeMx2ZhvYx3GAekqM21OQyHG+kaRuu0kbg+rbe8HVUvRKp/d0f
	 KpDx7LuwWJjZcdCVXndF99zHTCRlW+Zr2h1kMJQ5E8buAz3LUXfhLa1mm01mD8TeMl
	 +LcRrkO1EZNopBdndvg3mBB+vKidFIWroH8mYuW7IoOgX0UCWbxgTBJRPLAAdnTuXF
	 X2Jad80WruOhgwUUHqh/S2DgaRqt8WF8D8bTUGDnt9BTw3aiW8MsQncAT6gLJHDdQc
	 h2hC9tVA589QlnrGHNOTLNxw7MMwJku6rz0dxqydQ+XLeAzFuFWmSe/WDogT7cq+y2
	 X5qznQQAgO1jQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A91F26076B;
	Mon, 30 Nov 2026 16:22:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D26293C0
 for <intel-wired-lan@lists.osuosl.org>; Fri, 27 Nov 2026 02:43:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B8D93608CD
 for <intel-wired-lan@lists.osuosl.org>; Fri, 27 Nov 2026 02:43:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W6BtHPEy_SOG for <intel-wired-lan@lists.osuosl.org>;
 Fri, 27 Nov 2026 02:43:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DAC776071D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=111.22.67.137
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=111.22.67.137;
 helo=cmccmta4.chinamobile.com; envelope-from=guohongyu@cmss.chinamobile.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=cmss.chinamobile.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com
 header.a=rsa-sha256 header.s=default header.b=jsoFFDGC
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com
 [111.22.67.137])
 by smtp3.osuosl.org (Postfix) with ESMTP id DAC776071D
 for <intel-wired-lan@lists.osuosl.org>; Fri, 27 Nov 2026 02:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cmss.chinamobile.com; s=default; l=0;
 h=from:subject:message-id:to:cc:mime-version;
 bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
 b=jsoFFDGCXuxkmfLAwLMHFDBwaWTuD7F+kDtUIUkXYCGf/1NyHQm88N2ZoESxjT2ZzArqBNlP29dmt
 e/RfLcNs3Nb27Jp8h9K95h//rRYeVZ8qnE6VaFtcJQiR1b+i67f/cbi9las4vyb0Z3O5uhN6kmQU3X
 3PLEwz0dcQTd61og=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
 by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b08edc9223-00ce6;
 Fri, 27 Nov 2026 10:41:13 +0800 (CST)
X-RM-TRANSID: 2ee86b08edc9223-00ce6
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from localhost.localdomain (unknown[223.112.32.189])
 by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b08edc8228-0b34c;
 Fri, 27 Nov 2026 10:41:13 +0800 (CST)
X-RM-TRANSID: 2ee36b08edc8228-0b34c
From: Hongyu Guo <guohongyu@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, alan.brady@intel.com, 13057616121@163.com
Subject: Re: [PATCH v2] idpf: fix vport_id used as array index in MAC filter
 async handler
Date: Fri, 27 Nov 2026 10:33:58 +0800
Message-ID: <20261127023358.258140-1-guohongyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179574583226.3135.4850818709708500001@kernel.org>
References: <179574583226.3135.4850818709708500001@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 16:22:00 +0000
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Medium finding is real and already addressed in v2, which was
posted before this review ran: the handler now returns early when
IDPF_REMOVE_IN_PROG is set, before it looks up or touches any vport.

The Low finding is also correct.  The old code did not just read out
of bounds: when the device-side id was in range but did not match
its own slot, it removed the filters from the wrong vport's list,
and when the id pointed at a slot that was never allocated,
vport_config[] was NULL and the handler dereferenced it.  v3 will
add these cases to the changelog.

Returning the slot index from the lookup instead of dereferencing
vport would close the remaining window between the REMOVE_IN_PROG
check and the vport->idx read.  I can switch to that if preferred.

pw-bot: cr


