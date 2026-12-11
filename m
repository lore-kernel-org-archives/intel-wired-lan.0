Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2185606A31D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 08:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=GKQU8ZHT;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NRHAjJ3L
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B62DB80B5F;
	Fri, 11 Dec 2026 08:31:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zV4bJX0KDcNi; Fri, 11 Dec 2026 08:31:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AD6B380AF9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796977914;
	b=Om8TxC0Q4A2wX8AzPxr1nEaF1zR/ggzs/zRZGTB6VtAaVIjlJBxxU5q/Kecb3Tq6bdN4
	 P1GFrpt1FRqA4lAr1A23NPMw8tgdyI06I49lYpz16xBI9d5Tw9NShT03isNW2QCttkvlH
	 +ad5WqYYTufPk7Ajma6zHvXWbym6J3u/uDVS+YezNhCAHxQ1vXPj23DbdaDIK7JMqsMN8
	 cBWFHVgcRMNYZuNgR6wtHzyQsWtptO3+uwuXTAgf3ouEToiHurA8QVcgMygPIvHcwAm/O
	 opTOsBybLwU9Ctih/LpHb6KiBYgkaUtvkPka6ecdPGq1khqejjiX7jyO2Yd4+Ga0cFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796977914;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3FAh9X7LhfJJV9ClxxEBrk2fuLxdC80WSP6l3iTm5M4=;
	b=mr9NuD9b+XNeNo5UnLaUx4whvDFFk0LUXVJc4Zj+M2v67y7CelmYmsbnWW6xNrNdDEDK
	 nuQob3iV9WT4VmeFdRT6Y1q/N/ImdNTm2D7WGUIAx7RcwBGnAUulA1jgPoFbM+ChTD/m8
	 vRoTflfY3iDFhw+JPMbZRBsBJJPYYNSiC5Xo3edcL5GE90CKexICAUW1xPf2rFMvX5AXz
	 ouYckoHwiKSbOkVPVesrPhrKt++Vmapl9F49QJ9DTCJ4Dxudd/gcjf/5/B520rdWMvC0d
	 eZhrQcPcTRosZKzhC52kDQTNeljWmV5+9TQF0zq+s/bfHQYt2z5seanfx6HnwqMj37A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NRHAjJ3L;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796977914;
	bh=3FAh9X7LhfJJV9ClxxEBrk2fuLxdC80WSP6l3iTm5M4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=GKQU8ZHTbHCqg+whf9Y2s28ocmNsUqlo8IM+2Au/NqEQvj2BtShF/6XDYOLmT+JMr
	 igZbvd48whigNXo/FO5iuZM45rqjVpuon4sr32BU94MmmUEDKjAx5jS1f1ns5TyJ6Q
	 5HfPWXdoCtaq+CsvckRMfKbAtzECKawhscfe50f7yUZeVph0XMtrwvzImjYUgIVSYE
	 Xz/xhW0tKV0EWuBg/bdQlHcLg7eQTizKlc5Pwy3W5R+43X6SN+DKhJVoANCdf5vwGk
	 NaUeAOHW+S7Xg0hw50CIMrrLyZGjBYolH2YOG/djAr4ePhp1nD2UE6xGPIvye+LE2k
	 VMvTXK5ol3M+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AD6B380AF9;
	Fri, 11 Dec 2026 08:31:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9215F372
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:31:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 83B7580AF9
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:31:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GEDSlvSa6e7i for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 08:31:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 841C480A8C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=NRHAjJ3L
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 841C480A8C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:31:50 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 943371A1A4B;
 Fri, 11 Dec 2026 08:31:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 673A360223;
 Fri, 11 Dec 2026 08:31:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A64C411ED13A8; Fri, 11 Dec 2026 09:31:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796977907; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=3FAh9X7LhfJJV9ClxxEBrk2fuLxdC80WSP6l3iTm5M4=;
 b=NRHAjJ3Ln3+C9i87u15KpMvU+wRFr/9YdpveRnGBpbJ3GUTBPlUehwUb8pvVRE4xsEcsNM
 q/B5YxLwKkKNCb+Vx0YfaPdPHkJpRsfvM4AocZzy4lTS1pLQgtOHCr6ck612sBl7lbUR4a
 kzfdnLsZznMezE3nDpTNaUpyp1Vmj8YazYuB6zOa80y195OeJTp7Cq+VB3k0QyEnvnjX+K
 +kff1lT0A+RwMkY0IxE4KLNFGzL9LEm9L8lcbvAXt+vUTAsD7DpflgAoaHafINM7o6DdjG
 JsvSBNrl4x5qbYwwGCu4sD7ZsQg+iR3HqYdkwrdZ5qTq1bz+WkpFfZU7qr34Nw==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 matttbe@kernel.org, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, thomas.petazzoni@bootlin.com
Subject: [PATCH iwl-next v2 0/5] ixgbe: Align the Pause behaviour
Date: Fri, 11 Dec 2026 09:31:36 +0100
Message-ID: <20261211083142.186032-1-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This is V2 of a series to make ixgbe behave consistently with ethtool's
expectations w.r.t. the Pause configuration and behaviour. Similarly to
what's done for IGB, IXGBE doesn't report all the modes as supported,
reports the Pause HW setting instead of the user intent, and doesn't
implement pause negotiation correctly.

This V2 adds the x550 support too, but was only compile tested.

Thanks,

Maxime

V2:
 - Add the x550 corrections
 - Update patch 5's commit log
 - Remove a stale comment in patch 2
 - In patch 5, make sure we don't report a stale mode, reported by
   sashiko

V1: https://lore.kernel.org/netdev/20261208154019.39592-1-maxime.chevallier@bootlin.com/


Maxime Chevallier (5):
  ixgbe: Take the user intent into account when pause autoneg is on
  ixgbe: advertise symmetric pause only for full flow control
  ixgbe: x550em: advertise symmetric pause only for full flow control
  ixgbe: report asymmetric pause as supported
  ixgbe: report the requested pause settings

 .../net/ethernet/intel/ixgbe/ixgbe_common.c   | 17 +++++++++++++----
 .../net/ethernet/intel/ixgbe/ixgbe_ethtool.c  |  9 +++++----
 drivers/net/ethernet/intel/ixgbe/ixgbe_x550.c | 19 +++++++++++--------
 3 files changed, 29 insertions(+), 16 deletions(-)

-- 
2.56.1

