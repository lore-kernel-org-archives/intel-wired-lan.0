Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CFA606A32F
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 14:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=lvBCOe8e;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMJA6y79
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0491280E12;
	Wed,  9 Dec 2026 14:03:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Idy8Yl431ntx; Wed,  9 Dec 2026 14:03:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6C18280E14
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796824994;
	b=fBD+T+nsIFxDOrwLu4Mm9bxQSfBSouAdsJlPhkgGoTtyCiu6nOjiMqH67JW7zoIzSVr1
	 UPFitup0LJJKUSW6TTYaL8Y8qOIVq4l4YeXcMScVMP4rd9Dl23qCcgobR35iO9BPNIfbD
	 ROMAR2/zE/t0OUn60nMAq4O3hjv2rBKRohRslXLNamL5QXTrRp3Fb69MEPF+wj+Qk5Lxq
	 zP4ea+AfcD94wU9WgOUKc/1MUhlhfEbTJZTwYXRNQu9Sz1ogJqAJBzHbYcJ+F/PMBPuP0
	 jM872wmKaU5wjVM4Pt24tZT/a6riZQOHg3+zM549/WJ9mI/OiSTkzZsvZtUkCHKibAg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796824994;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Subject:From:To:Cc:Date:Message-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2AarsYVFICkUbXajHrrufWQrnLcO8BtGc5fsl0PM+FE=;
	b=BKnlxwknH+5XRiFiCiIG17YGmisbpXFNLZeoDbfs0SX5Jo5nhIBZPLoxzFXWLmPxNtOV
	 mo8M7Qen6DhFHuOVfga0+TTVd1L5J3pu9Bi9Lipln27Q9PhmsExSvXNGVBhRLfO8slfxZ
	 03J1ZelNzcg+V3Dw7sc6XshgP3QQWwdHpCty4Clp335E7QDhfsVhc5gBGECmN7+NRRCkV
	 fiIfI8Rb8PGUu3/nFDyp1wx/r0zsP+W+GavH15g8q8zjwwCpwN/yHv7UPRMkjWrJvSu23
	 PhTLgv8Hro+m2hu638a5WZ6m2NpIFObzl78FIJvQucWliztE/2iZW4B0aW0eYHCBI6g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796824994;
	bh=2AarsYVFICkUbXajHrrufWQrnLcO8BtGc5fsl0PM+FE=;
	h=Subject:From:To:Cc:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=lvBCOe8ehcgaONwJQAgXBQf6usUUpicHNDuGcoYYl6m3ItV2R4Ho54oB2Hf/QmRdO
	 I6B5/3+UBZqOdPrPf6QvfkOWxGQ1UqwS0CmnVg6MR8ZZ3ZkmGC7PqwNBTXENx372XU
	 bRJRytI0p5i5lvNBwF6qGDOJ6BStjIag0snRSCxMVaKyqCENdCGzvTwXQfilkeb67y
	 wamzhyBDg84OX2Pf2e4Kv5WuX4H4LnaRjlGebZizoc8Rs2eAJvhMr4lzgm1+CykeNl
	 d3VHX4Of3CMoz27EYI3SRg62LMtI5eeRwDw4aQAcpZTCE7wsOU459562fDpCZi7CB2
	 gEEdJ1i5xrnwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6C18280E14;
	Wed,  9 Dec 2026 14:03:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 861012BD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:03:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6C50140103
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:03:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YOBF4VgmoM1t for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 14:03:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C77AA40076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1029"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1029; helo=mail-pj1-x1029.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=sMJA6y79
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com
 [IPv6:2607:f8b0:4864:20::1029])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C77AA40076
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:03:10 +0000 (UTC)
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b413997581so673036a91.2
 for <intel-wired-lan@lists.osuosl.org>; Wed, 09 Dec 2026 06:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796824990; x=1797429790; darn=lists.osuosl.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2AarsYVFICkUbXajHrrufWQrnLcO8BtGc5fsl0PM+FE=;
 b=sMJA6y794DCrC9eLhf7q/ZJkaG7/DkZ83UthGHGDj363m28W+uJc522BZ4vsnnt0vr
 a40rlWCzXOBZZ3AIR3MF8caw2pzDY0YoKpF+RvVv4ezqYMthV70lBn18EKGIfYvVxDN3
 MsnRj8fHik78Vr8yVgrpIziJ0tvowZrfxuCWkxaPUUfcAoApGRXSPsj3Z19iUeWS2Vzd
 vT6EeVAb8ndXs3usGWellAr1OXaJ/CyxL9L43kDifEJcqhEHAN6g3h8H5bza8vq2jlkm
 wNjr/7IsXA2Yw+5QKYT6MSfHuXwUjqTyfLCDSaj2OQWSDbzzY5+ZgUc21idncn9AVZF7
 bFWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796824990; x=1797429790;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2AarsYVFICkUbXajHrrufWQrnLcO8BtGc5fsl0PM+FE=;
 b=veLOAjmW/PU8Dg1ZBEzK3PzC2AjjyhQF9nzmmf5PNmA6MWIA1PNmzvaDzxq9LCzsvf
 1WtANjGiJ9rg9qKPKEXPiGBPywm8n/73qkV3F7BVCserfuzwH/whd+0EZNXassDMqXQn
 NZv9bdhD+TdRQo2eXLkoP9NvUUQIP4QjIskr4Z+yi+rDvWnkGjH5INKCauGYCyTqz7w+
 sRmT89ZqPvcDq7FNdmubN9h15YyodR04LPNKUuQOlGOrqTP776ImISDbJywwX7UBdQy7
 F4yr+P8NG2AxjLeR9MZ/mnwgyLY8X7S2T91Da4tIKKWrWiPATKa3NFh9PZRzo5QtWUhM
 fwVw==
X-Gm-Message-State: AB4q+uHv/R590Nn/7lwZNWWhIWbZQeWYbDSysSjx+z6srwlNyKk0/4cb
 u+1k0laN9wOIz6ove5cSoXbaZkGF1CC4oF7iM3E5mMsdNn64uN0GJwZ3
X-Gm-Gg: AZFdTZc8ULulAQjQVBi6k608qowjQguhsGfh4upqe9lDRjGDwTYeuDK3njrkX3Pwycn
 wZwC5geaA7ype2GNyyxUxmpjkBgKTBz9abc4FBPLwwconqmu6XRr3KaTZixM2ODzfLTsxFbMx9S
 IKleJwnGcwkyx6A1/9z2A7BttI1+K6POEQ4GaMeaRKmubgfvWF6uYGo7rqACvRVvrOvK8xp1TAv
 83BJtxnxOMF4wf3FvukpsFVQaInGc5XNZcVdLJ9EiOPN9IWsygxCHmokAV+mTEyN1oeLBR20K44
 QZMe2i3CdYPy/YZH6ZQ4cHQQnWRwNsZtalqwKcjdY5S89XrILAuQX9DWHPYx3LaB+Nfn0Cix23O
 qWGdMnLF2jx2Nm7/V7gpA3OMkkqku3vphA/8QpxB50GdFkeyjypfodfg9ljYFbEv108QHqLUsDP
 n5KEl6/jXTobEobelhUhqeZun9J0beQgFerj1Xf86rDVE+Vy78h1xUEM7WQe0a72hwQMkX8kP6B
 x8BuxfoUNEXp+FZuY6Wm8VjdiMjoRnlMHjIlz9AL1b9Pe0kZSTAV6aep8U46rE1tCUZL0J8JXLp
 7zzDJjfpHJOPKYj8mZNCQAOq37uLLGraWK2EV2CA1A==
X-Received: by 2002:a17:90b:3891:b0:3b3:b632:7f2b with SMTP id
 98e67ed59e1d1-3b86f526485mr2798433a91.51.1796824989726; 
 Wed, 09 Dec 2026 06:03:09 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b884ccde03sm2267741a91.15.2026.12.09.06.03.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 06:03:09 -0800 (PST)
Subject: [PATCH iwl-net] ice: fix 200G ethtool speed to AQ link speed mapping
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 14:03:02 +0000
Message-ID: <179682498295.1750510.6111917676203606469@gmail.com>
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

ice_ksettings_find_adv_link_speed() walks ice_adv_lnk_speed_maps[],
which contains a 200000 entry since 200G support was added, and
translates each advertised speed with ice_speed_to_aq_link(). That
function has no case for SPEED_200000, so 200G is translated to
ICE_AQ_LINK_SPEED_UNKNOWN instead of ICE_AQ_LINK_SPEED_200GB.

When a user advertises a 200000base* link mode with "ethtool -s",
ice_set_link_ksettings() then finds no matching 200G PHY type and
fails with "The selected speed is not supported by the current media",
and the bogus UNKNOWN bit is stored in req_speeds.

Add the missing SPEED_200000 case. This completes the 200G mapping in
the same way as commit 2a6d8f2de222 ("ice: fix 200G PHY types to link
speed mapping") did for the PHY type to link speed direction.

Fixes: 24407a01e57c ("ice: Add 200G speed/phy type use")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Evidence that the bug can trigger:
- ethtool SLINKSETTINGS -> ice_set_link_ksettings()
  (drivers/net/ethernet/intel/ice/ice_ethtool.c:2600)
  -> ice_ksettings_find_adv_link_speed() (ice_ethtool.c:2487-2498)
  -> ice_speed_to_aq_link() (ice_ethtool.c:2436-2479), no SPEED_200000 case.
- ice_adv_lnk_speed_maps[] has ETHTOOL_FORCED_SPEED_MAP(ice_adv_lnk_speed,
  200000) (ice_ethtool.c:421), so advertising any 200000base* mode hits the
  default branch and ORs ICE_AQ_LINK_SPEED_UNKNOWN (BIT(15)) into
  adv_link_speed; ice_set_phy_type_from_speed() then finds no 200G PHY type
  and the request fails with -EOPNOTSUPP (ice_ethtool.c:2741-2745).
- ICE_AQ_LINK_SPEED_200GB exists (ice_adminq_cmd.h:1269) and is handled by
  the reverse translations (ice_ethtool.c, ice_main.c, ice_common.c).

Similar fixes:
- 2a6d8f2de222 ("ice: fix 200G PHY types to link speed mapping"): same
  omission from 24407a01e57c in the other translation direction.

 drivers/net/ethernet/intel/ice/ice_ethtool.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool.c b/drivers/net/ethernet/intel/ice/ice_ethtool.c
index dffa213734f1..869477d27b31 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool.c
@@ -2471,6 +2471,9 @@ static u16 ice_speed_to_aq_link(int speed)
 	case SPEED_100000:
 		aq_speed = ICE_AQ_LINK_SPEED_100GB;
 		break;
+	case SPEED_200000:
+		aq_speed = ICE_AQ_LINK_SPEED_200GB;
+		break;
 	default:
 		aq_speed = ICE_AQ_LINK_SPEED_UNKNOWN;
 		break;
-- 
2.43.0

