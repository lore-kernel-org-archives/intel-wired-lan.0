Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C143606A682
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 08:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LvR6jCTq;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=pATTp4kk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D95AE80879;
	Wed, 30 Dec 2026 08:34:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VGVkcckjrPiX; Wed, 30 Dec 2026 08:34:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C7C5580934
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798619654;
	b=riFy0+XxQkT7YS0Zi9ax0ZUDMwlFSHmN0sM8w2znRwzk8GRJtbGf9D44JETOURF+PIxg
	 4w2ytobftDxxyX+W30LKWDedOKnm5PvRwsD8UaL6WV3O8iYXsnFf1hQlUapkRKXBfGw02
	 nqHaMUTNmONaVe7x4ytycVV8Ntmo1jtMU25uth1QBGkgGCnmdcskwv7iANTYZymI2MejQ
	 XVt1TkGXc8HLugSjrsWxZDo9W4r+CF6TVHkxXMS+mwg5rsaT8BLDuWMygqsxmiKp/ozkH
	 EbTGhwL+YQ9QU0Qox8PDBbBajZAnoNbVQbp4avDx9OhLmzGmzfRu9rHQ1mEJ7p48sxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798619654;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=wJNyqxK+mxQiqMttjPpdc3UvHkPkBdCxCHhCFk2nGQU=;
	b=aYvMfnf+qniebQBk6Aznc42NAaCECuxXU12h9Tsw71oSg/HiG5Uw9qXqL+Anhhb3D2Uo
	 pkHH8BjQH5Ba8h+UbaT9h81shkF7x8xy5GyHwbNK0DQCYIEzBZvTvjWWj4TH+bjoEb78m
	 LBqvIeLFVTzso81XCcJAhHrHjPjIv2hWuEsPVgVMaQtxAU09aE8mJudxBTo4IkqiTvPGj
	 WgNs9fr/xdkF77cHh/kc/1Sc3j972ydqCeK1NSFII4p0bbKT1k0fjK6qB8HFueaI1SAVT
	 bWtemXPpC0ZZVRoq4vyKive53JiUHjeYQ93nRIdf/cbP0xiTLzb/pOnqWs2J3FatOWA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798619654;
	bh=wJNyqxK+mxQiqMttjPpdc3UvHkPkBdCxCHhCFk2nGQU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LvR6jCTqx+ScZq7gWm4f+Pwx600E9jNlAtHZM++8S2lODSWVNmIpXM8wfCm1VC3rS
	 9sKM/cIQoxvtyS3B9NaTbp9RZAV8q6Kml0KuB/irjJ67BlFWFPqYLhvDTNkpGh9xN/
	 o8nBkB8dCJ8+Zju9mgDEEw0pWuErh4B4XflJc/WMuw5cu+G5O4l/DkbDMn5o8uy1Ta
	 c5cCurOh8FJJZBWdU0BSlou+4+wNJPKExPLKD0fokYTx0Sj5OHBma2/sEPBnCRBhyA
	 LwsvR6kyKaAzcjWEhwrZ10EhqPLM1TJU7uyVG/8TD8xzp0Fo+0HIche2ow1jTjIipm
	 QUSE1Ob4A0G0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C7C5580934;
	Wed, 30 Dec 2026 08:34:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D57B8D7
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 08:34:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BFF28606A3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 08:34:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e3YAo3Ng7r6o for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 08:34:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0EB7A6068F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com; envelope-from=an.wu@canonical.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=pATTp4kk
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0EB7A6068F
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 08:34:10 +0000 (UTC)
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 71BF53FE35
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 08:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798619648;
 bh=wJNyqxK+mxQiqMttjPpdc3UvHkPkBdCxCHhCFk2nGQU=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=pATTp4kkwlWEtMiii7eULJTF7sBkhg+EQ6lJ9nZts6nr0UBPC2+RSrGeOkJl3+84W
 y03CjJPeX+eo/OACOuLHPPXYGnGfmzDPpe7sC55N9NtpCbMxJfgrMLtduvo5m2C3ZL
 i1w6t2oJ8pMkbn2L6KiM7cvYxvu+k+rBopFexCUnvjhe/zP2RcjJbYPKGmCpVEh8MO
 UlyVX3R1PZeG41OYV0b3H8njXza6yIU+h5Jc9r9mSN4y8+QxP6AUBsLvwdHcaZz7ya
 dMWRNPCcMLehqV+IhfD5cdlBX2dCl6Syep9TfwWTurzF8ht5jEWgoVYIkiEAGoeiW5
 JWiOM1lDIhwYR2fk9iEcqLc5eRllWmJoB1+Rus6tmVZqgeLELYkyps0Bsng4a6bDOF
 cP8+UpbR3B5+Vr+LwsucZPieDtMPtACP8oCkKS0yth4YZCO4Z5HvSgYUWMRc++hExt
 rSXVkWWPYU1btxfC37l9Fy1Ux8zYN3OXGbXr9mWoU7NEqAHgBHVuuXvoDrssR1LJI7
 Y9TA3+WFdzpBAN4jpJkKhHVT1GsN8lJK1Ut4cu26VuP6s1ChDBHI4O4QEnJtVV2c0F
 bGx36EiXi3Xk2DRhESEcCbAbwQAznNN6iKcAGExYkEtdnEukN+4iCFtdTCj3W+qa8k
 bpH63hucEH/DztP702WVIixw=
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f746c0dfa5so12383265ad.3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 00:34:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798619647; x=1799224447;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wJNyqxK+mxQiqMttjPpdc3UvHkPkBdCxCHhCFk2nGQU=;
 b=FtgYLLDoA/Oq6nOzuq/NKvcO418rpBemL5pgAZjl4GurToirCmzABYx9dj7qnd2UFd
 Ojmc/2zNl6CjXGWPDxhomMu5C+7hdTpqcIbgE/63FJvQSItZh1VJeny+LofUf6Hk16Pn
 k0K1MHKk1IfnBYtbaXMCWcwkqE4lZSQuRaSJCYJS0TdMZIsbljAqXX9Sn/F0Ywx0F1qp
 UKqAd7W1jDKL5KooLznVTjLb2huMKOePhD2K1uX2ESueGhYwCmTuLZhTLJ5IOtRa54c+
 t6XfsnRTa2xaa1rcWL7N1Cj9OHNJHdxu+4Amct3aA4gBqOkdcxW3PmopVyt8GUewnU2O
 KthA==
X-Forwarded-Encrypted: i=1;
 AL+hErG+cDas0QJuHoXjQT/E588XKPrN0X8bZ+kXL0ECN3SWE7MDOnXGykW0tB6GTq0YfCiH7FOveY+lCzC6bdUFL7c=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGcohwdG1cHhAMIhQ7LVuQ+jAbrb/13UHtYCS8z0DbLGjCnkX44
 UbSq3C6F+K+Ht+jB+WfZ1F0V0tm7YH4EGRQijcMyLEqEW5DXizkXRQzmp6Ib0tDib2/ZdciRvle
 6F0zErBFQcULwrqhGJp7cRQj0Vlmv3ugCAeb2d7uxJ4BYLMNpVQ6BrHJOAwq4+sjuDuCF6xNbbp
 gmdUrN2g9GOM4=
X-Gm-Gg: AZFdTZcHONMNN0gDVNH3IPHpmgWjDIhElPeoSSnQO0O+guZkpfXv/6BcpqieBgVAxNW
 mmazCgVSJhPJAumDwfBdQtJg9qgBbLzz9rdYnKz8LxlEcg0QFF0l5W64SAwEXJSkwxtp7fmtdq3
 t0KDjVyQGjn+0+PhGFMkUwoomKW3k4sQHFOZsPYdhkG008mP/cIXBN8et0JNduKzbxp0GQRJJ14
 /fbFvetG3YrXo7/WQTLqNpubmoXFz0mNjQXnpdi1rBZs6Gy3IvG61XzR5LytWlcoO3ZfwVrNM9b
 tMg07IIzkZeBcqkZ6YeyMYJfE4OsgM1xccYVMhs9tF2NYqsIORPXLCa9mq/fCP6qKnH6ziCEERa
 KEZ2zH3kq7BcF4wm4s8uuFxG/9yuKwcbwfXYIkdTs3TIRrZj7tjBiLO14DI6NsI3oPuaf51XdJ6
 3wAe9Hudbw3gsUj+Cg26eqX3SiGlAcwiO6foOUW0pGo0bt1xURv8P3er2wCAfyqfzu6R2uMrdFW
 mFc5XOrakgxR0LJg4IVZ3rL0GOuUGcu2Dg0S7gQqUKhEJSwfwRbYVvemEqzjkj0nYiFHBewnem3
 4S5ci7YiFpMtZwjExYq8DMmQZA==
X-Received: by 2002:a17:903:230f:b0:2f7:2cbc:7532 with SMTP id
 d9443c01a7336-2f7722e55ebmr309064225ad.2.1798619646535; 
 Wed, 30 Dec 2026 00:34:06 -0800 (PST)
X-Received: by 2002:a17:903:230f:b0:2f7:2cbc:7532 with SMTP id
 d9443c01a7336-2f7722e55ebmr309063935ad.2.1798619646108; 
 Wed, 30 Dec 2026 00:34:06 -0800 (PST)
Received: from localhost.localdomain
 (2001-b011-2008-0239-9eea-6db7-f2f0-74b1.dynamic-ip6.hinet.net.
 [2001:b011:2008:239:9eea:6db7:f2f0:74b1])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a51c09dsm224141905ad.59.2026.12.30.00.34.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 00:34:05 -0800 (PST)
From: ChunAn Wu <an.wu@canonical.com>
To: Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Cc: Vitaly Lifshits <vitaly.lifshits@intel.com>,
 Chia-Lin Kao <acelan.kao@canonical.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH iwl-net v2] e1000e: add more Dell Pro systems to disable K1
 list
Date: Wed, 30 Dec 2026 16:33:23 +0800
Message-Id: <20261230083323.2324323-1-an.wu@canonical.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout
and re-enable K1 on Meteor Lake"), the following Dell systems with an
I219-LM do not enter SLP_S0 during s2idle:

  Dell Pro 5 Tower P5T1270
  Dell Pro 5 Slim P5S1270
  Dell Pro 5 Micro P5M1270
  Dell Pro 7 AIO 27 P727270
  Dell Pro 5 AIO 24 P524270
  Dell Pro 5 AIO 27 P527271
  Dell Pro 5 14 P514270
  Dell Pro 7 14 2-in-1 P704270
  Dell Pro Precision 5 14S PW514270
  Dell Pro 5 16 P516270
  Dell Pro Precision 5 16S PW516270
  Dell Pro Precision 5 14 PW514271
  Dell Pro Precision 5 16 PW516271

The CPU cannot reach the deepest platform sleep state and the PMC
hardware sleep counters do not increase. Disabling K1 on these systems
restores SLP_S0:

  # ethtool --set-priv-flags <iface> disable-k1 on

Add the systems to disable_k1_list so that K1 is disabled by default.

This is a workaround until a proper fix for the underlying problem,
which appears to be a handshake issue between the driver and CSME on
I219-LM [1], is available.

[1] https://lore.kernel.org/intel-wired-lan/867b03c6-258a-4b0a-a79d-c67f35f60876@intel.com/

Cc: stable@vger.kernel.org
Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
Signed-off-by: ChunAn Wu <an.wu@canonical.com>
---

Notes:
    Changes in v2:
    - Add more systems: Dell Pro 5 16 P516270, Dell Pro Precision 5 16S
      PW516270, Dell Pro Precision 5 14 PW514271 and Dell Pro Precision 5 16
      PW516271
    - Rebase onto current net.git
    - Reword commit message
    
    v1: https://lore.kernel.org/lkml/20261230072124.2122449-1-an.wu@canonical.com

 drivers/net/ethernet/intel/e1000e/netdev.c | 91 ++++++++++++++++++++++
 1 file changed, 91 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 4a90caf62..212f28043 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -96,6 +96,97 @@ static const struct dmi_system_id disable_k1_list[] = {
 			DMI_MATCH(DMI_PRODUCT_VERSION, "ThinkPad T14 Gen 6"),
 		},
 	},
+	{
+		.ident = "Dell Pro 5 Tower P5T1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Tower P5T1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 Slim P5S1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Slim P5S1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 Micro P5M1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Micro P5M1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 7 AIO 27 P727270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 AIO 27 P727270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 AIO 24 P524270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 AIO 24 P524270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 AIO 27 P527271",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 AIO 27 P527271"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 14 P514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 14 P514270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 7 14 2-in-1 P704270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 14 2-in-1 P704270"),
+		},
+	},
+	{
+		.ident = "Dell Pro Precision 5 14S PW514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 14S PW514270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 16 P516270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 16 P516270"),
+		},
+	},
+	{
+		.ident = "Dell Pro Precision 5 16S PW516270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 16S PW516270"),
+		},
+	},
+	{
+		.ident = "Dell Pro Precision 5 14 PW514271",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 14 PW514271"),
+		},
+	},
+	{
+		.ident = "Dell Pro Precision 5 16 PW516271",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 16 PW516271"),
+		},
+	},
 	{}
 };
 

base-commit: a522a9955927556602df5ed2d8be68cd72531f16
-- 
2.34.1

