Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE6B606A32D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 18:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=fgv1zZTS;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=eXn8Ktfd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2039D60F7C;
	Thu, 17 Dec 2026 18:43:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TuULAsnx0giJ; Thu, 17 Dec 2026 18:43:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8674660F82
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533033;
	b=BBylC3LgzmRSn7kRrzKtNEwLZL0sa4gJ6Ph2FbgA5u7TfZ+pQifZGslewTZBUZVO+1y1
	 YSkxHBdjCb8wq6pMmTRebix8U8j3XcZch9I2lpKOS4UjrYBXCwcbdOueVW8vjifQotIlW
	 XzqhYfOYFsjsh+mslA4897Hc99F0T+NFJje1zHKtMuOyG4GLJmo3I95iGs0pd0GU1jr6L
	 nUixky6oYM7a4/dOmBgFlz/XQI1H1+VxKAO9xgO5A41vs2j8sd3wWVaVcKVyFz7X14trr
	 SRxEhrRYex9fTCJGWTxQska0QGDpeefLQhteadiVzC4koxKaMweFYwdZxKX8wxOB49g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533033;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YtJiskHrzJCERmPlNGNB9/eV6h623kdTp28u8TAH8NI=;
	b=bX7bYI7ZyJUqPa6N+6oxiQEve+nYbfaz5Pl4/fIU7MBJJtIJ1ww/3Mh2JD/jCVmXdptz
	 U6ar+Siti0wrpgIxEgrIAATvCOXag8bsjTCvMzX1WPHF4kQZGA1a2fzbMUwYGLvFnN/Uy
	 o3xS42pwIcyeTewBhwUsD4D53NFAmp4DFTVAdrHkTi02LKd8nBmlo3VBGIGbmzRT94V6f
	 efdLd1cs/BMVqSC9PwvvbZpXO5zhfmt9kSil+Jx3waIvLz1ijQuqa2YvxQelmZc/pFwUC
	 jCucuV2pnWpBf+diHACIJbebDV8HaBlAIQECkaVXC1L03FWgYqRNy3yUZ3qv8esZIcQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=eXn8Ktfd;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797533033;
	bh=YtJiskHrzJCERmPlNGNB9/eV6h623kdTp28u8TAH8NI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fgv1zZTS7CsO2rSx9xdI2oVULRR4JdWHM+pv20pDDN0SY+uT+iebS88kHdNKTo36c
	 1AilO+udyCFxEsyCYcv0v/yNcVQjdmfvTOMZP5rIW4cyb69PbMrGSZLpWvWVZVia96
	 KRZklOVJVRHKKpcSht9vy0tPLx/jpMowfGpT4/hDOhkOiwwWurk648KICksPB/hcUG
	 sE7w7TWK8vCifv9gDJzHhky16AW5PFOEmeLe3c7SGCQfHI6AaHmQVrLhi6VMq2MLjO
	 dPU3d0oR0+nlN+38M/JfNGuHhAohpCfZCOWiFreMDodeBfT6SWrIQ+z7QZtzhYPOoZ
	 JJeB20DWtm3Hg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8674660F82;
	Thu, 17 Dec 2026 18:43:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D1BBF3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ECA03606FF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8busA-Mx-4Dh for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 18:43:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6022C60F93
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102d; helo=mail-pj1-x102d.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=eXn8Ktfd
Received: from mail-pj1-x102d.google.com (mail-pj1-x102d.google.com
 [IPv6:2607:f8b0:4864:20::102d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6022C60F93
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:48 +0000 (UTC)
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b532dfb874so734427a91.3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797533028; x=1798137828; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YtJiskHrzJCERmPlNGNB9/eV6h623kdTp28u8TAH8NI=;
 b=eXn8KtfdeVJPp52insBcHSYW9G9MHMSpUEN4uF8xmx1tRaBdPgpAwK61+/v3AaGodF
 stqGfuUV2RjB/884uE5Q1lhg1l9bmriKfJ9tvoXPyYeNtrPMQwu6Yw5bX+egsu7rYYVP
 RUtMgGUmzmljipxUT6G+SFHDBWk0A9eAViMpCVtIDhbenN74BCNmrSHQ493X9oiwbh5v
 yJXP/BzBRaPFVpypagYPdfjcwau++0bMkSrJsNKfqx9l2WHr/b6JZUxEFZkBRM/g87P+
 hGNDLfI8lHOLhArq+EOLZ6dcv5Kk6pyiHyskZkHqkHz9z113/6GfxD+0qUK0gybw20TP
 awMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797533028; x=1798137828;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YtJiskHrzJCERmPlNGNB9/eV6h623kdTp28u8TAH8NI=;
 b=bxdL73NHhKdDGxy/WjWnKW6c8+1HFI5NnRNrjqJzHb37lxtdRvMqo5GWbE0sdM34fc
 JeginwFlFLSL8Cxq9F41B6GEIQDU+w+erUy8fmLCBFjhzKUCKc20NhUjc13gYsQbaFnO
 EshJVuH5qdIkoUU5nPyr7YPfbm4uNAuL19OoGpYNPJYdY/+bOWnBrolA7QDz8h0gNtns
 A5buVu23fkBRLa4s3YXcTVv1+ciCx5YIFxGrshvR7HWyJa4CXrCxLpgWwu+Q0rHONe8q
 b/bdfiFI4CTnBJ60yNl/IlWUfD8j6A5aYizH0mkrjdUXi1l8yGj1zqSmpgctY2q7CamJ
 KtCg==
X-Forwarded-Encrypted: i=1;
 AL+hErGL2410/viDZINvDglxSlf2pSoU5fStOmOKk/5b0AiHIlyHGP53GD9rwXodOoJafTZPWHk7savVA9QAtXFjh7Q=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFKh/IQW4r7gwoxo/2WxufVdQxxMxiRXF+oJj+wQeitngTmNeEg
 0L1mkSDEx/waKZvruSn26MadIWcDmYxcJkZs7mSpO92a7fTpn1jT1LXsOWEnTVbOG0Q=
X-Gm-Gg: AZFdTZfXTsrHdzZ6o10EJqYhm+2xfgqMEUOOS8j5Wbo9M+qLW3+7LuwRpDHQZO8wWyV
 9regy92JpcPgsZTYzZX31ySyMz/x0k/Hi8okoo0ydviiTmo3Bajms20hilWqZ0HhipP4kTRwGrJ
 CXZrbihPRqiDUGKVdr/hDMTUhDn0OMTASTrFQyqo6MywmiibVhIh7nZkQvfWbKBBTujbTCn9U8z
 RAl/hNCZAYstufjf2oWlrZzMx1GtXjo/hMUwrSD3vbn0m+I0FUWmm7kh4d8zKVETHZJUeeXvJ+o
 y/gNBQsuHRU8hlT+5dNwYpD21dgYT11oMV3cgs0KgLNppYgfLu5t2kZz6OmSXbw3zW+D9kRJF6Z
 tDPrtoW7stFTO2Bf3CNpKnjg/uce5/1ZFG/q0+ctzKfjBZKzptE0S54LUwnKmsgUUMmsPlyfrAx
 WiHtMBCk05rh/tGlFKvsGUO37nuNB6XWPkwAGh10qEaxAWjz5L/jx0Ldk72KMRwsygSzjEwJo90
 nRq1eO0Uttpue4cI4GLO1qnNLEQsmLrKnWXKObJxtNiraehfj1QGhUHCBsK/geyf1WzpG/0dPt3
 eZE4IdoUxFNRZSbVATaYwdhqh8P70No9HBhR696J3Q29OMyq31r1hIqamF6W+DIX8yuM9Epbs/q
 YcPq/p2mRQi4=
X-Received: by 2002:a17:90b:590f:b0:3b9:5ccb:6b50 with SMTP id
 98e67ed59e1d1-3b9702a1dc6mr2102213a91.58.1797533028395; 
 Thu, 17 Dec 2026 10:43:48 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:43:48 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org, Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>,
 Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org,
 Joshua Washington <joshwash@google.com>,
 Harshitha Ramamurthy <hramamurthy@google.com>,
 Gerhard Engleder <gerhard@engleder-embedded.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jeroen de Borst <jeroendb@google.com>,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Praveen Kaligineedi <pkaligineedi@google.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>,
 linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 7/9] tsnep: free the frame copy when XSK zero-copy
 XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:24 -0700
Message-ID: <20261217184316.28888-18-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If tsnep_xdp_xmit_frame_ring() then fails,
the copy is leaked. Free it.

Compile-tested only.

Fixes: 3fc2333933fd ("tsnep: Add XDP socket zero-copy RX support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/engleder/tsnep_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/engleder/tsnep_main.c b/drivers/net/ethernet/engleder/tsnep_main.c
index 5db04e209dc6..d25e6d7cd1ee 100644
--- a/drivers/net/ethernet/engleder/tsnep_main.c
+++ b/drivers/net/ethernet/engleder/tsnep_main.c
@@ -755,6 +755,10 @@ static bool tsnep_xdp_xmit_back(struct tsnep_adapter *adapter,
 
 	__netif_tx_unlock(tx_nq);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (!xmit && zc)
+		xdp_return_frame(xdpf);
+
 	return xmit;
 }
 
-- 
2.47.3

