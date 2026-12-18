Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DB7606A33E
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nJv3pqDY;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Fy2Thb+q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2E2E581EA0;
	Fri, 18 Dec 2026 20:30:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MT7xuDtKeXJj; Fri, 18 Dec 2026 20:30:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9FA0C82496
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797625808;
	b=s0UM7Y8Oygh+4kxXT4PtmNZc8/AUVEt5lji/7eqcsCSdekYJHIpE9G3w11s7rzhtt5ho
	 6si4het8sZjm7cAMNchRKtDn5bZO9CLeR+/VAv9pL/jZ0e5K2xgGiLwBRBnweSCdoIdz3
	 1japRfjcIoHIGwW0zjoTuypOgZvSysCzGBVEbPPdebVqcz3ZwvrqtCSipu974SXOrwrUX
	 trQCNE7e2cre6Br04GmQby1DzquXudDb7M7jiOj4xr64u+YgSBTVNqU60p10km7aAjsN4
	 ONVnYGlFpOu0gSUkPWeIx51JicZ+ANvtKGcARIuW6gUe9HKHZdHNNYD0at8OYYe9AYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797625808;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
	b=IUQG7IohH9SPiMpyS7DQHHR2OD1HC0DP/5qN5SNZxuQgbu+F4LIwiy94vJSVPPWKRw/Q
	 PJzPeYCg+hd4ultpSbe11NbhifNxOGwsXuP1Obb5B8bCV5YPnmzSHgv734gr8m8ekyRB+
	 er2Q+ERKKTY1YgDQ9iun4UiqRWEswpSUVCoWPHcU9Etk3UqgHCz3b0Zr7EvX58OOvyN4/
	 6EmvBpb/4jxhny1p+uHHxzFNCk2GwVbjJzEHbMkZWE0+yCUD6Pyw4sW4tDkMOthDNlHdO
	 hhhfrBlXQ9Kum/3d1ARrvvz8vUQqxjrYkwZSt9vLb5DSur11X/VIv/8DfIFXQ4ejvqA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797625808;
	bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nJv3pqDYP2/3yI1qQL2ZiK+KQsFRyk1kZgx91lK/ctkUok8CN/hWy2p1z5xq+4lOI
	 rhHZgb8mgHQ7w0r1xIEpO0LvtDxZtqySXeCstfJQrxe45JWv0/6zHmukCTcqmtfn8o
	 JxySwtJYbkh3ZGBJmoviPNe8PpI3Pz07xkWiyNJe5Qp5AhnNjiH8YNq7TAQVnLbAyQ
	 9pc+gDZK9wsLaPvC+6zylvtA0b8B3VmZfv+MChZYaLw6rYCWJNGgc5xrPCkuZdHIiT
	 vWDIy1WEN1wDrfCbh9j4mydZ8aBXPG1HHj9jTBigEm0ttGaLty6MDBDrUMTHAmc22f
	 fnJJk4BAtvGbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9FA0C82496;
	Fri, 18 Dec 2026 20:30:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 02AE5311
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E87894008F
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EfRpM8egv39k for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 20:30:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5F1DD40070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=Fy2Thb+q
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com
 [IPv6:2607:f8b0:4864:20::629])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5F1DD40070
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:06 +0000 (UTC)
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f53ee71e36so14426165ad.2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 12:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797625805; x=1798230605; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
 b=Fy2Thb+q1w96pnx0VVDunbOuKzMf3H9LMhfbqZRmioRfSr+vU5pCLxpkgivV7wOBQ/
 bsIrF+O7ysZxRkgUIrM+/brGYpm6LbAXSfyta3m4mi0C7eESKfHKyFs1AgZYFS5Qdzwi
 By/rg+k7ulesVOra8U3cgFS/WVNDLu6LSxekeoZZ579mRtwQvF75VKs+D7+f68teU6aT
 yrxeIHvg4Nr5KQsApN65B9YuLEPP4PTjpCkf9tgThgdOMOuhtTqAxM2XteKATmE0e6rs
 PEOSN7DugYzybwjH+hkM10v+7QJh6tKPmpl+0/VOJsXxDP/I5OVBgG51wY5DoOvmvv3X
 x6dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625805; x=1798230605;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
 b=Z4JMBvwdlUIx2Whmxm9aYDszqPpih3MFSUs1vwY7kMdSgEqwPT2J6EyLUetPH/NvFQ
 jfEWWpdGdoPabUxH6xRRT31EYFAc0JNYYJb+hZqPGbZGaxJAbnWBZuMfv/gWXwUvK/7e
 SIWrDwxop1w5zRciN3+m0K2pTqr7Lz/dNfVRlU+2rOEqrHN0cTurMPbclNrcF/dYt0aj
 7gvvIUU3ilOTUQDDh2tXgeoaezJD2dXp76yJ5BNueRwLJcCkl64mpeY/RpnZmm3Z3BY6
 qRyIyf6FqICfE9vmgfd9ZER2V5n7bHDxC/WaY9EpanjhGIr4O3YPn3jYlynGhWwI2ZiB
 E0Ug==
X-Forwarded-Encrypted: i=1;
 AL+hErEF376lnGcxyduLsrBrJGQUMzPpja4cmM9B3n2MOJ4VkpXiBnRzxVpMP0BGdG0q/zYAj5HAmpHbxxiA8Y++OWw=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHXONBLLtrcG6lq5uXSKZYdFdcZNtyuDB9wSz78Ga7qy7cT9VT4
 NoaaAyMXTVz9a9M4AY6DanUSLs1YRBasEs1A7oVVI3ch3nDsIg1TNUbeRB23L9DV1Pg=
X-Gm-Gg: AZFdTZcdF+X3ZLmchAAPS5bMOLf1YFE7zianSqPKt0Pi8XRmOF6t3MDgnUFrVl6JR4L
 zeoxTgLiv4FZ1U8oRNhQujE9FsZG+Gn8zywQ1jKVr8XGRrE7Rg+PA6id9LOBCp/CWT0VraSHDs2
 uwrtK0fdqV6XdTmswYPNrZ83pHNAwBzQ7FhINKtLylBuwhMlzMFyGfEfBVsDJ4ttle8ESd/sLep
 TTJGyDdefUR5Bdm24R75zmXqtUPYLpNl57qElyYqB1i9xq62J8u93WH7AqHx8SBZgCbSDZT2lT4
 TyfXXAM2RBxg55DyD/60+hBT+a55BjVahOvx6Ii8XaMnjV1DIigMa5s42Ykf0QQRZ30Ow8pxDXI
 nsc+vsD43YmnxnZuxwfuWHgC4J19VWgvsRim+OnPMTV+qOnTxIdHPUCXXNf0cSFHTl+g0M5OJse
 jgQMiPOvK9C1CVWbDk73DzUxhio1IEhGiBqobGxKr2SmNJSeREDBW8Mtv+gOv016XxodOyPEa7t
 VRPpMM6Qf2bivZQDkZAbF0Uo6x+lFv0CyUqzrO0XDGfRwhza2NrraJOLSRuJeL8fxh/XUHAs7aY
 h6Id3+JblkucXJ8ZVteYgTBDhPBCj9hab6oQWev5up3kXSu9T2qWAWXruz88xxez6eIsx7TM0GE
 GJMYXrUsxXf1qoQ==
X-Received: by 2002:a17:903:2ac4:b0:2ef:d157:e128 with SMTP id
 d9443c01a7336-2f549264a35mr61477685ad.52.1797625805408; 
 Fri, 18 Dec 2026 12:30:05 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:30:05 -0800 (PST)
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
 linux-arm-kernel@lists.infradead.org,
 Lorenzo Bianconi <lorenzo@kernel.org>, Ankit Garg <nktgrg@google.com>,
 Jordan Rhee <jordanrhee@google.com>,
 Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: [PATCH net v3 4/9] ixgbe: free the frame copy when XSK zero-copy
 XDP_TX fails
Date: Fri, 18 Dec 2026 13:29:58 -0700
Message-ID: <20261218202953.3275-15-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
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
and releases the original. If ixgbe_xmit_xdp_ring() then fails, the copy
is leaked. Free it.

Tested on 82599 (X520) by overrunning the Tx ring through a loopback
plug: each failed XDP_TX leaked a page before, and none do now.

Fixes: d0bcacd0a130 ("ixgbe: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 0d56466956c1f..37ca74862331d 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -131,8 +131,10 @@ static int ixgbe_run_xdp_zc(struct ixgbe_adapter *adapter,
 		result = ixgbe_xmit_xdp_ring(ring, xdpf);
 		if (static_branch_unlikely(&ixgbe_xdp_locking_key))
 			spin_unlock(&ring->tx_lock);
-		if (result == IXGBE_XDP_CONSUMED)
+		if (result == IXGBE_XDP_CONSUMED) {
+			xdp_return_frame(xdpf);
 			goto out_failure;
+		}
 		break;
 	case XDP_DROP:
 		result = IXGBE_XDP_CONSUMED;
-- 
2.47.3

