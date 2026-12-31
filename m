Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C9A606A685
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7hPheZ9a;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ia+Gr5C9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 698D88098A;
	Sat,  2 Jan 2027 14:11:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oCyG-cFZnvCV; Sat,  2 Jan 2027 14:11:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D76BA80879
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899118;
	b=ETStuPEf4Y2tzGdWK6gAntAYIX1+yV72U0fKwlJ3pdoiBFZi1dsVUfJ3cTy3zRyMM8nv
	 0w6uAINsPG1FjhjjqqujRAANa4laealOQhqJLna1bB9/SitQCxI61exMKXg0tNHLHB6bK
	 TChoiEuvSw7GCyERNoZkmFh0IdCfOLQ2TZSz0YZZhAlLaHYecE/hPzQvQ/WTHihzet8sZ
	 U6n35ZVEyMEYPhnw1jCinT5+N0icbb7BKwm6JGk8waxG7xexSPWDIP/4A62u2BMTL5gE0
	 4oNqzR1G10tZUeync3KfgqlRrCYrJ9+7gNl1m+sH9tTvGuMrL7R7eXZDDTvj8JU0v5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899118;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=pkBkVrNXmF+gKP7ORCsGafOxyD1+aM4oFjRDP6mJL40=;
	b=brer8GPf3pjzXAV+NMWTPBQtPrVktHdzAtBkZb7eI6u/GTrsB0pRdCD7lNrhOspf2VQj
	 GpvHLsgN05oKs665mUt0tZaruzWi37k+fbXnt+NFPK2vY2Yfm8N/n3racc82MRuRJiWXI
	 OeY2ZJKzKj/AlSFy+uIM3vpv95lSFm63mSDY3FzzuyQ8h+6J3kTrJf12jUQmU7mWK5vxJ
	 ZDr2Sa0ge1qkmHWGmOtxMY+YxNyFv9SjMEJ4fkyPnIl7cj+8mgyV8xh7YYFf3WLrkUEJg
	 HyIaxcOs0Jn8M/78EzFnmzD5EMmP9Z6tPYo7dvCV2jVkXsaLbs6TjE6uKzLUsqTn3ZA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899118;
	bh=pkBkVrNXmF+gKP7ORCsGafOxyD1+aM4oFjRDP6mJL40=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=7hPheZ9a4sQgaMdfOueu+2vAlQ7PGwmXysD7wtaw766vEezTJwK3ZoDQ+NVh+2A+H
	 K15/naIaJVt3c3wUMP1Q2BIC0CQimLf1xM/QG+bANaoa0VIQL3xq89T4ykJV46kUAj
	 4BOJK04jyWlU6Me4hXGgGWy72DVfYSHk3xwVNbYYbVARO7Dp/xWLgwhtBDcm8pNPUn
	 T5TYWfX0lPA7jk4r8oU1gPLlHL3vXHRtpAoOJ2MwLkN+S/iFjIsinZelz4qnQR4E10
	 ZjYEYVJb71CYe4jj27+U6G3M00/Ww6kY/YNEYt400ilsB8rh4VFhqQ9Lh4tW0728++
	 UTmiwuuuoVQhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D76BA80879;
	Sat,  2 Jan 2027 14:11:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8140F1137
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 23:09:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 677EE60661
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 23:09:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w5nXkFdSuWnh for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 23:09:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 685926064F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=omermetekaya0@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=ia+Gr5C9
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 685926064F
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 23:09:31 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bdb10988eeso64165375e9.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 15:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798758570; x=1799363370; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=pkBkVrNXmF+gKP7ORCsGafOxyD1+aM4oFjRDP6mJL40=;
 b=ia+Gr5C96jiHUAqul/uyvez7uowZufI2rRZ+SKImO3CrOJ2YGg9I7PME4TDv3wbtBU
 +W/VCs6CFrZlv7ZDmbHlfTNw0sH/jM2PPciJyekG7JmHIygwiOZmnEhkYP691kTtKA2E
 Qin+5nFs4sPb0g8/KHBz7mLXGNtK8vX9rmoM2k7t8VpHQ2fB8s6KYAiNtKaZpqwY0df3
 dEQ8Q1bY2kaasK3kkO43Im52HKfwZojxLUnpVcbzl+iur3IhO5Ybzo7gPGeOsYkYEYNH
 RegZ/ZXsVjuagRR9UKqQRYUrwTiGJci/5FIzuPh/2wj6oN531MiI7PzVlmFCfFcvsweL
 +Y6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798758570; x=1799363370;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pkBkVrNXmF+gKP7ORCsGafOxyD1+aM4oFjRDP6mJL40=;
 b=e2gglwifXpCaNXnQqCqen3fnVOGvHXjvGqJ4PCrwGIh4ZzlU82H3A/MeLg3e9C1jpo
 6faw1SjY2tYwB/2yvtW4ZIbw2D5AUZ2HFRgPBr4/MdeaadBlTxtjtUYrTVh1iuaBN3br
 sgNvJZ8Qo41ih2Sj1/Hln6OsLFGisvi3KIwP5ISGs+jnLxiIwnQ74Y86h5orlTRecKDn
 v41xGwyX2hgw/f2ktv2iNd+Cn+PiY0OyFVqsYaVehGzG1rxxymaekXn1ayx+dIPQQUKR
 oPU5a7Tyn6XD0h0dBPKZrPxBNeajQ8kJhHLA3zMhVNfwylTBJnCKgDgFF8Xew4Rt0hUe
 5S6g==
X-Forwarded-Encrypted: i=1;
 AL+hErFeAlB5V8jojy0U65lMDW1uhjVC+E3/Qo31k192cqRchZMgBOaa0ecw+JAT63/II5ee8ZwFA2XJSHfqzhvXRO0=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHdO/upm+2g/hmH74OIk5KwULJu0bdzqbS7zK/Uc3+gpkHQ2LY0
 SmFo9sdgLtTXP5U2tb4V7sjGKT6xOYt8YV3wlQOpLM6FDj0jwXjId9u/
X-Gm-Gg: AZFdTZf7xc2voxVIMesl+yR8rnwtFZ4oXwcvI2IJQbyKG5PMbRiYlHCS9n6xRFdtB6u
 UM2j3Yo581WVvnrrjTOR06bfDqnSxjqzkEogtxaH6XSWv/mPRelQ6F84COAGtf4ETBY+WB2KlrS
 iEZkGPurN2+koauWvJqvhqlEeUn8hkdALaUzGVFC5FydNOTMDYjIJrcnFanrWELbf1L/XlZxH/E
 Yq+FY4Ag8szbBhoqgFcnTPiz380uBB7twTx7q71+UPM6FAJNwaTXOt0ZTSSEST3JonHC45I4SPJ
 nNQFP5pFwqGF3svUWeOKv3DPH2IGpPp5+S8FkEqk1vcb1XAgdYFOahd799uHLWNgwEc5BQNRCTf
 Z/nXucJR6T0fqMeHPDEGt6BWgF5xWgRznkGB+h437i8BIqZKupSbRSYt/luBZEyX4NKyPZpHnN7
 ilchSRkHvVCR/u9SaxA/uarrq5JqR332n9LjpdgU+SO0rnUzXPr3ucF7Cf2UMvdlZRt+45LS0vJ
 jg3B7Wjz2lFPOztgOp8AB5yXAeSzcXCvuJ4Q+ibdv6oW1syycUgJg4nV36RDNpv0GQdRi/NnitG
 foYs2J9dgj+ZqDE8ZdDVbweCtN9jkOHcZe2kXyOLDx+6BuWGO3vMg2nlgDfg+Lem0qoXOw==
X-Received: by 2002:a05:600c:34d3:b0:4bd:c114:f2a6 with SMTP id
 5b1f17b1804b1-4bdcf8cc1a8mr474011245e9.16.1798758569789; 
 Thu, 31 Dec 2026 15:09:29 -0800 (PST)
Received: from metepc ([46.197.184.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32b42sm624581555e9.1.2026.12.31.15.09.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 15:09:28 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Shannon Nelson <sln@onemain.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org
Subject: [PATCH iwl-net] ixgbe: do not handle VF IPsec requests without IPsec
 support
Date: Fri,  1 Jan 2027 02:07:22 +0300
Message-ID: <20261231230849.516139-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:45 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

adapter->ipsec is NULL if the security engine is disabled in the device
or if its tables could not be allocated. The VF SA requests do not check
that, so a trusted VF can crash the PF by sending IXGBE_VF_IPSEC_DEL.

Reject the requests in this case.

Found by Sashiko. Compile tested only.

Fixes: eda0333ac293 ("ixgbe: add VF IPsec management")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
How to test: send IXGBE_VF_IPSEC_DEL from a trusted VF with adapter->ipsec == NULL

 drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
index bd397b3d7dea..a1ffb4530f17 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
@@ -883,7 +883,7 @@ int ixgbe_ipsec_vf_add_sa(struct ixgbe_adapter *adapter, u32 *msgbuf, u32 vf)
 	int err;
 
 	sam = (struct sa_mbx_msg *)(&msgbuf[1]);
-	if (!adapter->vfinfo[vf].trusted ||
+	if (!ipsec || !adapter->vfinfo[vf].trusted ||
 	    !(adapter->flags2 & IXGBE_FLAG2_VF_IPSEC_ENABLED)) {
 		e_warn(drv, "VF %d attempted to add an IPsec SA\n", vf);
 		err = -EACCES;
@@ -988,7 +988,7 @@ int ixgbe_ipsec_vf_del_sa(struct ixgbe_adapter *adapter, u32 *msgbuf, u32 vf)
 	u32 pfsa = msgbuf[1];
 	u16 sa_idx;
 
-	if (!adapter->vfinfo[vf].trusted) {
+	if (!ipsec || !adapter->vfinfo[vf].trusted) {
 		e_err(drv, "vf %d attempted to delete an SA\n", vf);
 		return -EPERM;
 	}
-- 
2.43.0

