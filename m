Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D605606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 16:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=qoGig7gA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBG8HlfD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3296680F80;
	Mon,  7 Dec 2026 16:07:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wy6Mu3H1-ldv; Mon,  7 Dec 2026 16:07:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 30F1E80F55
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796659626;
	b=IeewQMbfd7opx2QWmYbOTnBEcLZLJmEOfj1sUilgCVKaBnh/zmpbAkaBVbycyXaZpmIj
	 OFkga6BiHII3BntFvZQnB1wRqLI1cmwwbQv1BnLjfyQQHkxjdvBgoxjR7hQ74T5XZs+cf
	 R1mTaAWQRy9SMpjIPY7jokNaFr05sgR6dVVDu0HEvsJ7md75TJ++CMMkzDaPOZQr0G/9M
	 D+8jN8eAPRpdqEYngkOVUpghP/uYLDtgbcTcePcnrl3rqAzS//0TgYkSrdlXMGd1aQuI9
	 nAFHqb4YxFKKANdpkAqYzw0EWn2Ttxe5BVjIsHsKpZXYBj5xFssdmBc46EEEVg0pCfg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659626;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Subject:From:To:Cc:Date:Message-ID:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=L/p+o3H7sv063pzpspRl8lAGqan637rVxxHIW2/M9fU=;
	b=dG2TMaObtEhfqIVWvDqc0yh3/OOQmAflPQDCgbZ7ra19xXzGtlifHyP6TEN6s+rnbU6A
	 BNCSvRKkJMp1BrLVxiCc+0vNVpTfG4hsAs8YGxk913/ehN6nWiKuAxduu844X4YIuYBye
	 IQcIOjCrXoN/96bhcw0PuNtIVkOHxwQYpCl3dxIIsUBGsaBlnBe8rL1ILyLs17me5RF8e
	 iby4yVpy4qclaqERO5qwD5tk/giQ8qfeEUYEQUVk0O8DPcfrKsmNiILK2tLFuB2ukxAP6
	 4R7PBC4DETzn7yJTeFLBhJeajz5h3dxyYis81N9CIBvRENRmHnbOT1lVfJiETHADY0Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796659626;
	bh=L/p+o3H7sv063pzpspRl8lAGqan637rVxxHIW2/M9fU=;
	h=Subject:From:To:Cc:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=qoGig7gAxnUZnTSvY+RhhLfsD/caCZz6YCyuSNWPKkZ60WmlxIIPhGtod3bjF1nsH
	 ieqEFxuShNCruDyZkTevBvsgSLaWVKAz2itF0anyGn92EsaS3+eKKJ1bqhgEA0ihr2
	 bLl1seQL+NLrWHJCLS8XDyz9M6dqxg719TrGPW9r+NdgdLKy7qKoA7hFgvVHGH3jSO
	 qVGjY2kjp+1ARsD/0ZW6tF6RRfq/4yQMsLNmZeKkMoRpYrLrtmZhsctVEw0xRRuv7Z
	 9AGqas3fE5aWrRMYOayzxJEkKoOMbHwZgBja5PlAjw8wv+nEk1VWvJ3yzqHN0/Txmz
	 DcxdrLyNG9khQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 30F1E80F55;
	Mon,  7 Dec 2026 16:07:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BF78C372
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 15:40:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BD0FB400B5
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 15:40:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QuZ9cb75wECd for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 15:40:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2329640085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::635"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=aBG8HlfD
Received: from mail-pl1-x635.google.com (mail-pl1-x635.google.com
 [IPv6:2607:f8b0:4864:20::635])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2329640085
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 15:40:51 +0000 (UTC)
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so23855785ad.0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 07 Dec 2026 07:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796658051; x=1797262851; darn=lists.osuosl.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L/p+o3H7sv063pzpspRl8lAGqan637rVxxHIW2/M9fU=;
 b=aBG8HlfDfkuDeGIsZkUJS/ds+PdhQ+WNwNV7DpEJits5ZhS9Cs4yZ2pJDdFRVAdaYA
 ypMa0cTCXNvvNeET1SvljMVD5+Qdm2hncmS9kvUBvqsUU6jQWdn44uCz3YwfWf1iz929
 TY+ING2r0PifZ9UZtHnUbHAH/+3kNAl/8BKjt+AEOFLT87KjVGUtUSJB/onoNdeyrabQ
 9cbqNlaNtry1bwZ8Q+xihgNNVn6rJvb47h5lkCUgAzmN4M+CkXYoPJJcg8zVEybe+RUG
 TYbScRvfTpROUHe8G4FKC84brv6nHd4PNGDgKLw7JsAQ2612TudVjSDVjaRXYDmTW+vh
 X14w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658051; x=1797262851;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=L/p+o3H7sv063pzpspRl8lAGqan637rVxxHIW2/M9fU=;
 b=On0ZSwqXuxU+otiEo7XWvYjn+gnXJnP3lqyyQF6/OhdM8BWGg14BCTR6mw7GNOxHo8
 2ILBIUnWbaeaPSufxAsjbPKCHr7mE7Gm1U/XuRW3scDbe+qqhmB3RXxIILkD9F3L3r0O
 X4uTiU8lnocHB1huzeE+Df0i8Shur/K0EGLpUVLO5dNaC62WU0Pv4RIV+3TJdzceqK4Y
 OXH9woy4kEhQiU5N+JYHYQ6kBZRc5/FFfG8OSSKWe1bbVgiPm13woSY4ELS6W1Rt/Kwg
 RKWv4Uibo+qV7yeaLFXKrsAqCNh5lncRwwJy3gsrJlfMmNyiSdKtl2T5GEYtMcU3mmDa
 1EQA==
X-Gm-Message-State: AB4q+uF985hKEFwCKgBTGJNMDlG9gB1wyoPtT6s5ki4ImbpBoWioiT7t
 0AICi9zNBuoV7PUhvGQkcCLqvCCO4nIiF9asHrNR7NNLwKXEGi80kqAO4kqj6DnF
X-Gm-Gg: AZFdTZew6mfgei4BM9H9WdZLw0iIBk4bKJ9rCwtUgzyar0AjUcqrpRKBscqJhfuEIjm
 WrY7slkhz07iyy4UKwueb9k49Z/ywcsRGV9tzmhbl5bMRPOzc/rgSTQtzs1L804Fu3Ft7RDLAuD
 lhCMMxpyDFQpUP/wmVLR5u8lzgutRxWsrf5B9xiNW+dQRpouCp0X+zbcxrz4dL6FidZeD8X5dDz
 C6kBLFzdKcsRTIKNXce5gjAjeq6V7SoCAuWiqTKVCndDIST9w+qpw1azTwnD/OGtxfmIJ158nBb
 krHie5nf4w4ZH+J71HHALtb28TWIMjB53ydg1MOaZ/Y04ounjqcS0sDw0sMeIbnWdn0EgwqAqjy
 Z+YCak/bHj8aWVyi3qrzae3U0eL1SEZ972yLw6bwV52GsKkG86h7tRnXVkVDSCLL0eO4le2jVcC
 gLUXrmRhU6zq5bgcS8qRtoduqk08anyaQFBDY3Kg+YcIcA7N5bgaAUpqRL8p5CETrR1XRZZqnPK
 DVj11PD4ZsHSbt3h/u4tkcD6r1B4kuDndlZfapjhMYKVkJBnozGPwzOZVsNJVJUegK9qMDvXWAF
 MbqHVv2yCx7iEAzVqm849BGst8EtUuPa1FH1NqZK
X-Received: by 2002:a17:903:18a:b0:2f1:7196:7ef2 with SMTP id
 d9443c01a7336-2f1ba1a879dmr100630695ad.67.1796658050948; 
 Mon, 07 Dec 2026 07:40:50 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b78faa33sm52850985ad.13.2026.12.07.07.40.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 07:40:50 -0800 (PST)
Subject: [PATCH iwl-net] ice: map 200G PHY types to a media type
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:40:44 +0000
Message-ID: <179665804477.1184304.5098156870738807181@gmail.com>
X-Mailman-Approved-At: Mon, 07 Dec 2026 16:07:04 +0000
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

ice_get_media_type() translates the PHY type reported by firmware into
pi->phy.media_type. Commit 24407a01e57c ("ice: Add 200G speed/phy type
use") added the 200G phy_type_high bits (ICE_PHY_TYPE_HIGH_200G_*), but
did not add them to the phy_type_high switch here, so every 200G PHY
type falls through to ICE_MEDIA_UNKNOWN.

On an E830 port with a 200G link, phy_type_low is 0 and phy_type_high
holds one of the 200G bits, so the media type becomes unknown. As a
result ice_get_link_ksettings() reports PORT_OTHER without a media link
mode, and ice_set_link_ksettings() returns -EOPNOTSUPP while the link is
up, so the speed and advertised modes cannot be changed.

Map the 200G PHY types the same way as their 100G counterparts: CR4 as
DA, KR4 as backplane, SR4/FR4/LR4/DR4 and AUI4 AOC/ACC as fiber, and
AUI4 as DA or backplane depending on whether a cage is present. This is
the same omission that commit 2a6d8f2de222 ("ice: fix 200G PHY types to
link speed mapping") fixed for the link speed translation.

Fixes: 24407a01e57c ("ice: Add 200G speed/phy type use")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - 2a6d8f2de222 ("ice: fix 200G PHY types to link speed mapping"): the
      same 200G types were missing from the link speed translation added by
      the same commit.
    - c1eb3b6b6868 ("ice: Report AOC PHY Types as Fiber"): AOC PHY types were
      missing from this same switch and reported as unknown.
    
 drivers/net/ethernet/intel/ice/ice_common.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_common.c b/drivers/net/ethernet/intel/ice/ice_common.c
index 90e01eb49ea2..ce51f74f2535 100644
--- a/drivers/net/ethernet/intel/ice/ice_common.c
+++ b/drivers/net/ethernet/intel/ice/ice_common.c
@@ -605,14 +605,23 @@ static enum ice_media_type ice_get_media_type(struct ice_port_info *pi)
 		switch (hw_link_info->phy_type_high) {
 		case ICE_PHY_TYPE_HIGH_100G_AUI2:
 		case ICE_PHY_TYPE_HIGH_100G_CAUI2:
+		case ICE_PHY_TYPE_HIGH_200G_AUI4:
 			if (ice_is_media_cage_present(pi))
 				return ICE_MEDIA_DA;
 			fallthrough;
 		case ICE_PHY_TYPE_HIGH_100GBASE_KR2_PAM4:
+		case ICE_PHY_TYPE_HIGH_200G_KR4_PAM4:
 			return ICE_MEDIA_BACKPLANE;
 		case ICE_PHY_TYPE_HIGH_100G_CAUI2_AOC_ACC:
 		case ICE_PHY_TYPE_HIGH_100G_AUI2_AOC_ACC:
+		case ICE_PHY_TYPE_HIGH_200G_SR4:
+		case ICE_PHY_TYPE_HIGH_200G_FR4:
+		case ICE_PHY_TYPE_HIGH_200G_LR4:
+		case ICE_PHY_TYPE_HIGH_200G_DR4:
+		case ICE_PHY_TYPE_HIGH_200G_AUI4_AOC_ACC:
 			return ICE_MEDIA_FIBER;
+		case ICE_PHY_TYPE_HIGH_200G_CR4_PAM4:
+			return ICE_MEDIA_DA;
 		}
 	}
 	return ICE_MEDIA_UNKNOWN;
-- 
2.43.0

