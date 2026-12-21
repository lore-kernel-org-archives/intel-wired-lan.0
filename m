Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBBF60839E6
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 18:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=47n24gD7;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=A+N47noR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C836F4055D;
	Mon, 21 Dec 2026 18:39:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3KZlti9nZ_xj; Mon, 21 Dec 2026 18:39:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 332AB4047E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797878394;
	b=PCtGHEbG6iXW0itg/zYYDqsnmMW8NLEAfGCarO/lpMJ9wcDmxFNn24INdfhWy7592AaZ
	 kZrlGRqLKdBm5/4Ks6jEcoinKSoP8uXTv0XKiORr4f7raiEEDAxMULTrhp7CtfMUQEV5D
	 LmKjVlSAAPczealQkn0Es7fE5akTR0d/jTmPR+M9QWEcamac58ET7hmFYGJRwMOlm7tmc
	 YxoXVoHJoVfIs62fu3QQPOntQ25Bmbh1u18ILzeWsTGJBipm0D7Dle2Tp9h7qNwuQkF9Y
	 2u/wyeyDB3XsAgOFL/men1MuKfXr2cmWcJD0oiS72jMI/3vC7o3kB4CG2EVKgASqCjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797878394;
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
	b=aiv6Hat0FWiuOetOVLP7t/pGmA2hTIVS2m51/34QhSNsd81zSoZqGiW5xP1aNm6fenE8
	 Jx9gPMAFIpqLXwxCa/YGjWywN2Uiarfb/uEB7q9T2rqGFYgU5yh8tx6/mio/wPODAnzuX
	 SN3DQYg+vOiNfB4eEDeuuyZQrc5dUJQupZ6lwuS48XwFCKsbiHabZXEXasatd+8ZNaECJ
	 ZDc/XbyuTy/6Fq+jK44KXuOUbEg60Dne3awE7kwVE3/kEo1QN5BwvncV9AYOqOvycqZ/t
	 pWCxm0lPWA9HsiBjCSJrAC6bdIZh3AtO6zm3frtVh2I97/L8lITHQf4GZNoodCnBkVg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797878394;
	bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=47n24gD7VmcZZUG9dV4t+houxLZCnzRCCltRIYgsZPXtoO2/ryQDWpMqVmoWhKFx+
	 rr3wmd6b7wAQG5Goajj6yCgtKo6Q15NkPy9F0fMhGIHzkzciqyDSxZ/NeGL+Of1Vq1
	 osdcIGNiG7S6hOXIe42hoUgQG/v6TZg3gFbfANTCZ+IuUaSjbV39Sy44xSOfJcOSZ6
	 11j5bF36bYZPaTi9qigcVcz8J7OK+EqyfjoUXuKsKAUt+7J97G74E4IxTKIW4tqKsv
	 eYZwohsMRu1RpNUwwylovSqCCU+JheJa2dRrw84nawKOhlJUFm7pxK3z5DzBQ70E8O
	 li4UfSiwnxzyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 332AB4047E;
	Mon, 21 Dec 2026 18:39:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D4C1A6C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C663140150
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1DgLTF_d2oAI for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 18:39:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 31F554008E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52d; helo=mail-pg1-x52d.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=A+N47noR
Received: from mail-pg1-x52d.google.com (mail-pg1-x52d.google.com
 [IPv6:2607:f8b0:4864:20::52d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 31F554008E
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:50 +0000 (UTC)
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-ccca948203aso2017026a12.3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 10:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797878390; x=1798483190; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
 b=A+N47noR2UeHmKYt2+PGlk7XNyt/1Op7f62wQJxTq37kVVCb6MumRfupcGjBrn7UNW
 IeALVq8thRcjpcKzU3bJWCCHS632Ssj0TQCaid8Xk7nkaJZvJwyqiNCmSCE4+ERVewhG
 YEEUfubBxLg4e7vul1hrIZugggJf2lj0VaQJOOYiqtW59mgiPN99Win7IYdi8+kZm4Ey
 MtnC3iTSLCC6zz2qHjPDiO1GgoUNYLylgYWV6nWv4FTO0qM2Zc/mbEg8TCGAePBA1ScR
 MN5mz3ZTM1qasc6Ew8STQpvutTozoZzQtKlOJJUxtTzT/uv4vrbcy2MchK1IpLIzMae4
 /ajw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797878390; x=1798483190;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
 b=mHVrjLB6OBiwMQppEU895fAKFqO9UqRJiM+Hzi80meRV6BGtXSwhnZ4yjoZ/+Ih+rJ
 ySrfgOdqOQ/H+x4mAVWdBYGAoeBOdPCdLd+4FD1hofwn135aTYXo0WYgN0F0fCW+8rKP
 1vkJF/wc1Ya8wT0Cqn+NGnDXr8oMGiLRHvpTTKtaAbTDk7ws+ColMAzPVBY5UWcfqyxZ
 gNbybz0UC0iGlt1aOCZDBJ8uzCvPOAaNWtlxpGQcXtgThvvWo10AYbyzFT64Xcnok/+w
 TH2L2GzVcx1szx35WLM0Us3mHlbDqXD/mC4VVhMhpMHmoPdcaD47ftjvksxYNNMbk+jB
 KwDA==
X-Forwarded-Encrypted: i=1;
 AL+hErE8kSzhgqcwCb+Y33PPkXoCDzbuLxrupHsLjuWqgtidm8PZ6pa2OPEtiN+U9oTKY3oiYqOFqMQqWUiidC63emU=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEglDBo5pA199sLeET/tuNNwCb+zD/xDzi0IGYfW5hquYyGct7W
 qZ6kN43+FqM+jJfU91iuB0malofAO/7W1hbN8rExbE4l4eKUzgE7NO7B0ieLkrfnivg=
X-Gm-Gg: AZFdTZfXxvmZO9TrwdH78+lWvOIuOZJw5FTfzjbeosB5YvanKtFMqcUqD4Ne80sSLLL
 wKE2IX17A43O8g0glhhfFInhvcr1/12P9KsggmyBQZaAXxTGowM0t7WTkYkdjjb80JHTvHhmVMw
 /oTctPkF2dg1oUsK9TRtD7KgyyKQSiynjqa/h6ob8dvKjwea7wWg2LaAvtlzqfFjc7Cm1mbDHRT
 ua8x4eXbJ6dJ/CqvvI+goptcVgWyDmivNyAh0GWQvzUTjGeSlpVQMYKpF9p0+KYmDBaBuS1gkgV
 /PwqfuPz66+fKYAxzS/Sr8n3a7nErw2T6Te0TnfBUluYHxF2dQXqOv9Y5zpIozB6Rpe1d1qJgT6
 8KbXXmCekrHWl7OsRZaX6WLrs1AmchdD2m8dnHIFtUwZCObJcGL3LPvKirJU7QALG4zvFBXoAen
 XGK1lmRjc3qS/pth02OXX7qDJRWeu84+3/HAicNqdlQz5/jflqxa7VCcXx8OsPXuCKePBcOEy7E
 s2ZJd1obsHtI6pX5EeLcLEYmK0OSqNGmRG2JuUaa5X3Xx0uPSLJ7auQlWD/IKL0is87kLn8wYoC
 M/2RCACW8Za9GJtda6ulG+q5MC4nUwDWBFbaNp9uTrdLm+1ko86VKr4ex+xX3i1iGqeX5BiG4m0
 85v0swqqtwvcQ0jrGOsLj3AsCrUP0XpSAlk8=
X-Received: by 2002:a17:90b:180a:b0:3b9:c18e:7616 with SMTP id
 98e67ed59e1d1-3b9c18e765amr5429403a91.35.1797878390180; 
 Mon, 21 Dec 2026 10:39:50 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 10:39:49 -0800 (PST)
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
 Philippe Schenker <philippe.schenker@impulsing.ch>,
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net v4 4/9] ixgbe: free the frame copy when XSK zero-copy
 XDP_TX fails
Date: Mon, 21 Dec 2026 11:39:32 -0700
Message-ID: <20261221183927.15351-15-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221183927.15351-11-gsmecher@t0.technology>
References: <20261221183927.15351-11-gsmecher@t0.technology>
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

