Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD53606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 06:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6nBwbQ8U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0LEgBjD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4863340A8C;
	Wed, 23 Dec 2026 06:56:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pjx0pMu1xx9R; Wed, 23 Dec 2026 06:56:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 444994052C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798009017;
	b=CTV7QDbxKBOn6HhGVy+VqtmlRJDLJC+xUZo8iemvF4fmGHXf1TqHC0U+7AMajaRpdeQ9
	 BY4BCrDfv2d1O0wrk1VWEQelSh1/wVntfSwua3hT6R0BQmJIYjQysxjP/mAnPEr7KKflc
	 4gd2tXpi4xqZtO/yR1TjcfkSsZCmsWGPQlCqg0KmWpiJ/zYBRm5WlE6tVKAI/D0eW6JiG
	 Jkx0STSZjzigKxGr7G6NdmEeY65TWPffwbuc2mxrlm6gYzvxgpxNLVwvF61q/q+fgXIJa
	 kSgRPqFCa1dJfk7kN4TFpFbHkr9CPpJ9CnYEfosHHo0LoLCOfdX3CgNMq799UU1xKDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798009017;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Subject:From:To:Cc:Date:Message-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=r1SmUk196eUO7uGktg99FSKZvSSPvasLLbdI19H4l3I=;
	b=YnGG/yPjqW+BjZGZyzlekecHaaZQJYREAYJFtfECMGnvkiRTtJyD9xGRppzBmO/6qESx
	 CcUBx65DTA/rAHGYGBBNWG6+XJgLaZ57w9a6/69FqhWy4Ek5YhIscty1pqBNEhBZMXPA8
	 CpNHql5ExSJvtJ+lMYYbE1qjsqng4o8jYonZmMOUf617+0kuRAtF1Pk5RusoRIUFUf+ct
	 BcrCCLkTF/4yMQnKRkrewR/O87NlyQeUdIf/cxbHLNN2WuXUUFXOlyqOAEh5wKjs0yLU2
	 OtGGbi5fx4L8ZkC7eI1H1eSWUiPtLY1aKfOBz0LQNemfFiWTY8FlQYBEs2TG3GcwY7Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798009017;
	bh=r1SmUk196eUO7uGktg99FSKZvSSPvasLLbdI19H4l3I=;
	h=Subject:From:To:Cc:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=6nBwbQ8UI6i65fcVP6m9X9ZhaTGqgDHRpnMx/qBe4avVuoGA39eDVJAoGsKFEwhe5
	 hnz3Gce4PS/WfEvbu3t2fRNhWdWBqQTN1+TQwi5iPd00mW3bo7hg9VyHK0i++/hamE
	 rdtFAS1BIQxXcLxflwe+fvp6haN855bxZ749Nb5KeHYIRHfZTsnAbpuTW9WlnHd3k2
	 R6cHNgBGjkpE8sk5NE2wupT6JBNFtfVzLOA8ZAanGtdL0MdsC3KLmTCKkFMj5kMH/M
	 nf5jCY8/N2QgzbGw3yY8gYgDGCcfjAvdDYTDFh75SxXQbcHEhPJmL08dFXUIifx6ov
	 /PIw9AXccN9OQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 444994052C;
	Wed, 23 Dec 2026 06:56:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id ECEF96C
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 06:56:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DB9E8402BE
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 06:56:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vFQ83yV6PLdn for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 06:56:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 15401400CE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::429; helo=mail-pf1-x429.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=J0LEgBjD
Received: from mail-pf1-x429.google.com (mail-pf1-x429.google.com
 [IPv6:2607:f8b0:4864:20::429])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 15401400CE
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 06:56:54 +0000 (UTC)
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8e8253e8cc1so681127b3a.1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 22:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798009014; x=1798613814; darn=lists.osuosl.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r1SmUk196eUO7uGktg99FSKZvSSPvasLLbdI19H4l3I=;
 b=J0LEgBjDPu9bW32zddqc9RC7jsBHpeXbVzRjQHev3PsNeZ5Vvh/ZMFMzdT7EBNJKTu
 d553LY3WD4ciH2vgoki84tOxXzg2BbnIAVZ6A6u4ct4hxYxxAERbLnOss5LRFzFk308T
 CwdQwUdRO92is9dT8XB/RsCJc5Nn24X6GTghZ7PQajlobdCscTUpx8mqw9QiVqKRKeNV
 t9VzkrykiMCGP/fGHoyVMR6+A4Z7fcMiupdd7ZTQ9fpT07V7Sy0bOE12m129XyFjN4TH
 CDjY5zfAYJoSEYf1ZmkAUOIlc+PjQ6IoOnYbyIEHJMm5mUL0DeIW2oUZQ2rIkQsc4LRu
 bQ/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798009014; x=1798613814;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=r1SmUk196eUO7uGktg99FSKZvSSPvasLLbdI19H4l3I=;
 b=JlMErJjecYefAjEq7FjCLt7+oYB2BWcq03X+xFdoul9HYHeMX4w4Os0nTNvyKGnoLY
 7I3JWUjrIDClOMZhhcM6vbU1OtpqhIjaGC0pVMU+TYdgRLQSATLSo6kg0qnULrOsAOqB
 WJot0B26aQHGo+m0Mzmh5f7KH34DKse3523UFigGM7DtaQBSfPFh1A6uyBgqFvoDal0I
 8GwKHxIUJvKu4y9Hv0IavNf7wC9VWO/KJxTBDW+B8dNtBGS0rpCnh/4VTP3DfbmG+mm0
 RCsaKQoDVs8hfoCz08tE/JRrouwnj0XThvvyRapksQlFPan/IhBK+CecvyTZ5N8lhjhm
 g59Q==
X-Gm-Message-State: AB4q+uE5nuqncPM+g8gFU/TO4XF+TSHG5DdTYXhlkz0jbLyhViZxp/yy
 gGt1cLnz579CLAT55UTxkpQpjy7ts2pFpXM8mZMiv1GSbuTUhR15E8Jz
X-Gm-Gg: AZFdTZc8Vk98e6oFLTwKeURpnm8qQcKbOr93liX780V0C9W4AocqwfJMfyJjfXZhosH
 JxFZdQqGYpDgJs/yMgZ5hABGXD08frs+H/H6+ti8cpqvYNBWPGIvdO7V5Rf06+5V40m5EIkHzt/
 hz8asx9xhwx/7roZHVdjVsUKXFx6glACnzrS1MrlZOWbIPaWXIkwkJKGw2UUycftv8NPFmkJtFW
 dm5YafaeuEbXmxvgTrJiY8wSodzlPzZuPCYjmQttPPgEETujCBzNrLBzXkIHMxBBaSXJ7lAFTu9
 dlO/xGNEUrdBAF4SL8+h72kRjx7644nHSfIjmOpICUQB7AMB4Xa/vgwbyuB8G4IvjFLdxZEffrN
 gD01MmZglwNU/EOPwlO0hPVPZAweIIH4JRS4bwhAaKujVIG6U8f3LONLWHv/lnzsmSVOnCwPrfS
 P13AwuC9Sw1/ZDmfj5qybiNceoSYvUYQzmI3B5JQteIEfimPQ9+0X4ZmkbMi/Lg/zK5+t93rG19
 PQKYBkHbqgs1Un753eINLl9OZxFexdYJ3f6IhSBOpUAD72wFmAgaE8lTPwWu2m13Tv0uCqfWznZ
 UKDBmImh/P69k0niPFn/YtpY0wOGoF79gWHatKRvDfDVuuQJ0S10x4nzMq2BwOXSk92e1p9q+fQ
 IOqC1tjc=
X-Received: by 2002:a17:903:2391:b0:2f7:6c4b:e07b with SMTP id
 d9443c01a7336-2f77237335dmr43226605ad.52.1798009013854; 
 Tue, 22 Dec 2026 22:56:53 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a4fdc52sm85924845ad.27.2026.12.22.22.56.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 22:56:53 -0800 (PST)
Subject: [PATCH net v2] ice: fix 200G ethtool speed to AQ link speed mapping
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 06:56:47 +0000
Message-ID: <179800900787.3076131.17741693885420815262@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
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
Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - No code change. Resend targeting net instead of iwl-net, as requested
      by Tony Nguyen, and collect the Reviewed-by tag.
    - v1: https://lore.kernel.org/r/179682498295.1750510.6111917676203606469@gmail.com
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code.
    It has not been reproduced at runtime. Compile-tested only (x86_64
    allmodconfig); not tested on real hardware.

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

